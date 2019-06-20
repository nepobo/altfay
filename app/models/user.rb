# frozen_string_literal: true

require 'bbb_api'
require 'translit'

class User < ApplicationRecord
  rolify
  include ::APIConcern
  include ::BbbApi
  include ActiveModel::Dirty

  SMS_DELIVERY_DELAY_IN_MINUTES = 2
  SMS_PIN_EXPIRATION_IN_MINUTES = 5

  attr_accessor :reset_token
  after_create :initialize_personal_page
  after_create :initialize_main_room
  before_save { email.try(:downcase!) }
  before_save :sanitize_phone
  after_save :globalize_phone, if: :saved_change_to_phone?

  before_destroy :destroy_rooms

  has_one :page, class_name: User::PersonalPage
  has_many :rooms
  has_many :pins, dependent: :destroy
  has_many :schedule_items, class_name: User::ScheduleItem, dependent: :destroy
  belongs_to :main_room, class_name: 'Room', foreign_key: :room_id, required: false

  validates :first_name, length: { maximum: 256 }, presence: true
  validates :last_name, length: { maximum: 256 }, presence: true
  validates :phone, :email, presence: true
  validates :email, length: { maximum: 256 },
                    uniqueness: { case_sensitive: false },
                    format: { with: /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i }
  validates :phone, phone: { possible: true, types: :mobile }
  validate :phone_uniqueness

  validates :password, length: { minimum: 6 }, confirmation: true, on: :create

  # Bypass validation if omniauth
  #validates :accepted_terms, acceptance: true,
  #                           unless: -> { !Rails.configuration.terms }
                               
  mount_uploader :avatar, AvatarUploader                             

  # We don't want to require password validations on all accounts.
  has_secure_password(validations: false)

  class << self
    # Generates a user from omniauth.
    def from_omniauth(auth)
      # Provider is the customer name if in loadbalanced config mode
      provider = auth['provider'] == "bn_launcher" ? auth['info']['customer'] : auth['provider']
      find_or_initialize_by(social_uid: auth['uid'], provider: provider).tap do |u|
        u.name = auth_name(auth) unless u.name
        u.username = auth_username(auth) unless u.username
        u.email = auth_email(auth)
        u.image = auth_image(auth)
        u.email_verified = true
        u.save!
      end
    end

    private

    # Provider attributes.
    def auth_name(auth)
      case auth['provider']
      when :microsoft_office365
        auth['info']['display_name']
      else
        auth['info']['name']
      end
    end

    def auth_username(auth)
      case auth['provider']
      when :google
        auth['info']['email'].split('@').first
      when :bn_launcher
        auth['info']['username']
      else
        auth['info']['nickname']
      end
    end

    def auth_email(auth)
      auth['info']['email']
    end

    def auth_image(auth)
      case auth['provider']
      when :twitter
        auth['info']['image'].gsub("http", "https").gsub("_normal", "")
      else
        auth['info']['image'] unless auth['provider'] == :microsoft_office365
      end
    end
  end
  
  def admin? 
    has_role? :admin
  end
  
  def name
    self.first_name
  end
  
  def full_name
    [self.first_name, self.last_name].join(' ')
  end  

  def all_recordings
    pag_num = Rails.configuration.pagination_number

    pag_loops = rooms.length / pag_num - 1

    res = { recordings: [] }

    (0..pag_loops).each do |i|
      pag_rooms = rooms[pag_num * i, pag_num]

      # bbb.get_recordings returns an object
      # take only the array portion of the object that is returned
      full_res = bbb.get_recordings(meetingID: pag_rooms.pluck(:bbb_id))
      res[:recordings].push(*full_res[:recordings])
    end

    last_pag_room = rooms[pag_num * (pag_loops + 1), rooms.length % pag_num]

    full_res = bbb.get_recordings(meetingID: last_pag_room.pluck(:bbb_id))
    res[:recordings].push(*full_res[:recordings])

    format_recordings(res)
  end

  # Activates an account and initialize a users main room
  def activate
    update_attribute(:email_verified, true)
    update_attribute(:activated_at, Time.zone.now)
    save
  end

  def activated?
    return true unless Rails.configuration.enable_sms_verification
    email_verified
  end

  def send_activation_email(url)
    UserMailer.verify_email(self, url).deliver
  end

  # Sets the password reset attributes.
  def create_reset_digest
    self.reset_token = User.new_token
    update_attribute(:reset_digest,  User.digest(reset_token))
    update_attribute(:reset_sent_at, Time.zone.now)
  end

  # Sends password reset email.
  def send_password_reset_email(url)
    UserMailer.password_reset(self, url).deliver_now
  end

  # Returns true if the given token matches the digest.
  def authenticated?(attribute, token)
    digest = send("#{attribute}_digest")
    return false if digest.nil?
    BCrypt::Password.new(digest).is_password?(token)
  end

  # Return true if password reset link expires
  def password_reset_expired?
    reset_sent_at < 2.hours.ago
  end

  # Retrives a list of all a users rooms that are not the main room, sorted by last session date.
  def secondary_rooms
    secondary = (rooms - [main_room])
    no_session, session = secondary.partition { |r| r.last_session.nil? }
    sorted = session.sort_by(&:last_session)
    sorted + no_session
  end

  def name_chunk
    charset = ("a".."z").to_a - %w(b i l o s) + ("2".."9").to_a - %w(5 8)
    chunk = name.parameterize[0...3]
    if chunk.empty?
      chunk + (0...3).map { charset.to_a[rand(charset.size)] }.join
    elsif chunk.length == 1
      chunk + (0...2).map { charset.to_a[rand(charset.size)] }.join
    elsif chunk.length == 2
      chunk + (0...1).map { charset.to_a[rand(charset.size)] }.join
    else
      chunk
    end
  end

  def activation_token
    # Create the token.
    create_reset_activation_digest(User.new_token)
  end

  def self.digest(string)
    cost = ActiveModel::SecurePassword.min_cost ? BCrypt::Engine::MIN_COST : BCrypt::Engine.cost
    BCrypt::Password.create(string, cost: cost)
  end

  # Returns a random token.
  def self.new_token
    SecureRandom.urlsafe_base64
  end
    
  def allowed_to_send_new_pin?
    return true unless pins.any?
    last_pin = pins.last
    return true if last_pin.error_message.present?
    return true if last_pin.created_at <= Time.now - SMS_DELIVERY_DELAY_IN_MINUTES.minutes
    false
  end
  
  def change_password(opts)
    self.password = opts[:password]
    self.password_confirmation = opts[:password_confirmation]
    save(validate: false)
  end  

  private
  
  def sanitize_phone
    return unless phone
    self.phone.gsub!(/\s+/, "")
  end
  
  def globalize_phone
    cphone = Phonelib.parse(self.phone)
    update_attribute(:phone_e164, cphone.e164)
  end

  def create_reset_activation_digest(token)
    # Create the digest and persist it.
    self.activation_digest = User.digest(token)
    save
    token
  end
  
  def phone_uniqueness
    cphone = Phonelib.parse(self.phone)
    return unless cphone.valid?
    users_scope = User.where(phone_e164: cphone.e164)
    users_scope = users_scope.where.not(id: self.id) unless new_record?
    errors.add(:phone, I18n.t("user.phone.has_already_been_taken")) if users_scope.any?
  end

  # Destory a users rooms when they are removed.
  def destroy_rooms
    rooms.destroy_all
  end

  # Initializes a room for the user and assign a BigBlueButton user id.
  def initialize_main_room
    self.uid = "gl-#{(0...12).map { (65 + rand(26)).chr }.join.downcase}"
    self.main_room = Room.create!(owner: self, name: I18n.t("home_room"))
    save
  end
  
  def initialize_personal_page
    subdomain = Translit.convert(self.last_name.downcase.gsub(" ", ""), :english)
    subdomain = self.uid if User::PersonalPage.exists?(subdomain: subdomain)
    subdomain = self.uid unless subdomain.match(/\A[a-z]+[a-z\d\-]*\z/)
    create_page(subdomain: subdomain)
  end  
end
