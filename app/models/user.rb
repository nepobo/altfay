# frozen_string_literal: true

require 'bbb_api'
require 'translit'

class User < ApplicationRecord
  include Bitfields
  
  rolify strict: true
  
  include ::APIConcern
  include ::BbbApi
  include ::UidConcern
  include ActiveModel::Dirty
    
  attr_accessor :reset_token
    
  belongs_to :default_meeting, 
             class_name: 'Meeting', 
             foreign_key: :meeting_id, 
             required: false
  belongs_to :main_tutor, 
             class_name: 'User', 
             foreign_key: :main_tutor_id, 
             required: false     
  belongs_to :company, required: false
  has_one :page, class_name: 'PersonalPage', dependent: :destroy
  has_one :profile, class_name: 'TutorProfile', dependent: :destroy
  has_one :curated_company, class_name: 'Company', dependent: :nullify
  has_many :meetings, dependent: :destroy
  has_many :pins, dependent: :destroy
  has_many :schedule_items, 
           class_name: 'User::ScheduleItem', 
           dependent: :destroy
  has_many :documents, class_name: 'User::Document', dependent: :destroy
  has_many :videos, class_name: 'User::Video', dependent: :destroy
  has_many :files, class_name: 'User::File', dependent: :destroy
  has_many :created_files, class_name: 'User::File', 
                           foreign_key: :creator_id,
                           dependent: :nullify
  has_many :articles, class_name: 'User::Article', dependent: :destroy
  has_many :pupil_subscriptions, class_name: 'Subscription',
                                 foreign_key: :tutor_id,
                                 dependent: :destroy
  has_many :pupils, through: :pupil_subscriptions
  has_many :tutor_subscriptions, class_name: 'Subscription', 
                                 dependent: :destroy
  has_many :tutors, through: :tutor_subscriptions
  has_many :company_subscriptions, class_name: 'Company::Subscription',
                                   dependent: :destroy
  has_many :companies, through: :company_subscriptions                                  
  has_many :invitations, class_name: 'Invitation',
                         foreign_key: :tutor_id,
                         dependent: :destroy
  has_many :incoming_invitations, class_name: 'Invitation', 
                                  dependent: :destroy
  has_many :file_folders, 
           class_name: 'User::FileFolder', 
           dependent: :destroy
  has_many :video_categories, 
           class_name: 'User::VideoCategory', 
           dependent: :destroy
  has_many :document_categories, 
           class_name: 'User::DocumentCategory', 
           dependent: :destroy
  has_many :meeting_attendees, 
           dependent: :destroy, 
           class_name: 'Meeting::Attendee'
  has_many :conversation_participants,
           class_name: 'Chat::ConversationParticipant',
           foreign_key: :user_id,
           dependent: :destroy
  has_many :conversations, through: :conversation_participants
  has_many :messages, class_name: 'Chat::Message', dependent: :destroy
  has_many :groups, class_name: 'User::Group', dependent: :destroy
  has_many :group_memberships, 
           class_name: 'User::Group::Member', 
           foreign_key: :user_id,
           dependent: :destroy
  has_many :tutor_groups, through: :group_memberships, source: :group
  
  has_many :company_group_memberships, 
           class_name: 'Company::Group::Member', 
           foreign_key: :user_id,
           dependent: :destroy
  has_many :company_groups, through: :company_group_memberships, source: :group
  
  has_many :company_assignments, 
           class_name: 'Company::Assignment',
           foreign_key: :user_id,
           dependent: :destroy

  has_many :potential_tutors, dependent: :destroy
  has_many :notifications, dependent: :destroy
  has_many :homeworks, class_name: 'User::Homework', dependent: :destroy 
  has_many :homework_submissions, 
           class_name: 'User::Homework::Submission', 
           dependent: :destroy
  
  has_many :courses, class_name: 'Course::Entity',
                     dependent: :destroy
  has_many :course_licenses, class_name: 'Course::License',
                             dependent: :destroy
  has_many :licensed_courses, through: :course_licenses,
                              source: :course
                     
  has_many :orders, class_name: 'Shop::Order',
                    foreign_key: :user_id,
                    dependent: :destroy    
           
  has_and_belongs_to_many :occupations
  has_and_belongs_to_many :company_subjects, 
                          class_name: 'Company::Subject',
                          association_foreign_key: :subject_id
                                              
  before_create { generate_token(:remember_token) }
  before_create :set_uid

  with_options if: :not_simple_user do
    after_create :set_phone_e164
    before_save { email.try(:downcase!) }
    before_save :sanitize_phone
    after_save :set_phone_e164, if: :saved_change_to_phone?
  end   

  with_options presence: true do
    validates :first_name, length: { maximum: 256 }
    validates :last_name, length: { maximum: 256 }
    validates :time_zone
    validates :phone, if: :not_simple_user
    validates :email, length: { maximum: 256 },
                      uniqueness: { case_sensitive: false },
                      format: { with: /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i },
                      if: :not_simple_user
    validates :username, uniqueness: true, if: -> { simple_user? }                    
  end
  
  with_options if: :not_simple_user do
    validates :phone, phone: { possible: true, types: :mobile }
    validate :phone_uniqueness
  end   
  
  validates :password, length: { minimum: 6 }, confirmation: true, on: :create
  validates :accepted_terms, acceptance: true,
                             unless: -> { !Rails.configuration.terms }

  accepts_nested_attributes_for :profile, allow_destroy: false

  scope :ordered, -> { order(:last_name, :first_name) }
  scope :employees_of_companies, -> (company_ids) { where(company_id: company_ids) }
  scope :exclude_user, -> (user) { where.not(id: user&.id) }  
                               
  mount_uploader :avatar, AvatarUploader  
  
  bitfield :notifications_config,
    1 => :email_notifs_disabled                         

  # We don't want to require password validations on all accounts.
  has_secure_password(validations: false)
  
  alias_method :user_videos, :videos
  
  delegate :file_storage_limit, to: :profile, allow_nil: true

  class << self
    def find_by_phone_number(phone_number)
      cphone = Phonelib.parse(phone_number)
      return nil unless cphone.valid?
      User.find_by(phone_e164: cphone.e164)
    end
    
    def with_occupation(occupation)
      occupation_ids = [occupation.id] + occupation.children.pluck(:id)
      locale = I18n.locale
      joins(:page, :occupations)
        .where("show_#{locale}_version IS TRUE")
        .where("occupations.id IN (?)", occupation_ids)
        .uniq
    end 
    
    def search_by_full_name(query) 
      where("lower(CONCAT_WS(' ', first_name, last_name)) LIKE ?",
             "%#{query.try(:downcase)}%")    
    end
    
    def with_name_or_occupation(query)
      joins(:page)
      .joins(:occupations)
      .joins("JOIN occupation_translations ot ON ot.occupation_id = occupations.id")
      .where("lower(CONCAT_WS(' ', first_name, last_name)) LIKE ? OR 
              lower(ot.title) LIKE ?",
             "%#{query.try(:downcase)}%",
             "%#{query.try(:downcase)}%"
            )
      .where("personal_pages.show_ru_version IS TRUE OR
              personal_pages.show_en_version IS TRUE")      
      .distinct      
    end
    
    def with_published_page_for_locale(locale)
      joins(:page)
      .where("personal_pages.show_#{locale.to_s}_version IS TRUE")   
    end 
    
    def with_name_or_phone_number(query) 
      where("lower(CONCAT_WS(' ', first_name, last_name)) LIKE ? OR 
             phone_number_e164 LIKE ?",
             "%#{query.try(:downcase)}%",
             "%#{query.try(:downcase)}%"
           )    
    end
    
    def members_of_groups(group_ids)
      joins(:tutor_groups).where("user_groups.id IN (?)", group_ids)
    end  
  end
  
  def to_param
    uid
  end
  
  def group_members
    User.joins(:group_memberships)
        .where(user_group_members: {group_id: groups.pluck(:id)})
  end

  def attended_meetings
    meeting_attendees.joins(:meeting)
                     .where
                     .not('meetings.id IN (?)', meetings.pluck(:id))
                     .map(&:meeting)
                     .uniq
  end  
  
  def subscription_meetings
    company_tutor_ids = User.employees_of_companies(companies.pluck(:id))
                            .pluck(:id)
    tutor_ids = tutors.pluck(:id)
    
    Meeting.left_outer_joins(:meeting_participants, :meeting_groups)
     .owned_by(tutor_ids)
     .where('meeting_participants.user_id = ? AND access_mode IN (?)', 
             self.id, [ Meeting.access_modes[:for_pupils],
                        Meeting.access_modes[:registration] ]
           )
     .or(Meeting.left_outer_joins(:meeting_participants, :meeting_groups)
                .owned_by(tutor_ids)
                .where('meeting_groups.user_group_id IN (?) AND access_mode = ?', 
                       tutor_groups.pluck(:id), Meeting.access_modes[:for_groups])
                      )
     .or(Meeting.left_outer_joins(:meeting_participants, :meeting_groups)
                .owned_by(tutor_ids)
                .where(access_mode: Meeting.access_modes[:public]))
     .or(Meeting.left_outer_joins(:meeting_participants, :meeting_groups)
                .owned_by(company_tutor_ids)
                .where(access_mode: Meeting.access_modes[:public]))                    
     .ordered
     .uniq
  end
  
  def company_meetings
    return Meeting.none unless company_admin?
    tutor_ids = company.users.pluck(:id)
    company_pupil_ids = company.pupils.pluck(:id)
    pupils_and_tutors = tutor_ids + company_pupil_ids
    Meeting.left_outer_joins(:meeting_participants)
     .owned_by(tutor_ids)
     .where("meeting_participants.user_id IN (?) AND access_mode = ?", 
            pupils_and_tutors, Meeting.access_modes[:for_pupils])
     .or(Meeting.left_outer_joins(:meeting_participants)
                .owned_by(tutor_ids)
                .where(access_mode: Meeting.access_modes[:public]))          
     .ordered
     .distinct
  end
  
  def school_meetings
    return Meeting.none unless school_admin?
    tutor_ids = company.tutors.pluck(:id)
    Meeting.left_outer_joins(:meeting_participants)
           .owned_by(tutor_ids)         
           .ordered
           .distinct
  end
  
  def accessible_meetings
    #return company_meetings if company_admin? && interface_admin?
    Meeting.where(id: (meetings.pluck(:id) + subscription_meetings.pluck(:id)))       
  end
  
  def contacts
    contact_ids = [tutors.pluck(:id) + pupils.pluck(:id)].flatten.uniq
    contact_ids = contact_ids + colleagues.pluck(:id) unless school_pupil?
    User.where(id: contact_ids.flatten.uniq).ordered
  end
  
  def colleagues
    return User.none if company.blank?
    company.users.with_role(:tutor).exclude_user(self)
  end  
    
  # this is global admin role  
  def admin? 
    has_role? :admin
  end

  def tutor?
    has_role? :tutor
  end
  
  def teacher?
    #teacher has access to homeworks engine
    tutor? && has_role?(:teacher)
  end  
  
  def pupil?
    has_role? :pupil
  end
  
  def school_pupil?
    pupil? && company&.school? 
  end
  
  def school_tutor?
    tutor? && company&.school?  
  end
  
  def school_admin?
    has_role?(:company_admin) && company&.school?
  end
  
  def school_member?
    company&.school?
  end  
  
  def default_company_admin?
    has_role?(:company_admin) && company&.default?
  end
  
  def company_admin?
    has_role?(:company_admin) && company.present?
  end
  
  def curated_company_employees
    return User.none unless company.present?
    company.users.ordered 
  end  
  
  def name
    self.first_name
  end

  def full_name
    fname = [self.last_name, self.first_name].join(' ')
    return fname unless I18n.locale == :en
    I18n.transliterate(fname)
  end
      
  def authored_recordings
    return [] unless tutor?
    rec_list = get_recordings(meetings)
    rec_list.each { |rec| rec[:isAdmin] = true }
    rec_list
  end

  def recordings
    attended_meeting_recordings = get_recordings(attended_meetings, false)
    public_recordings = get_recordings(subscription_meetings, true)
    (attended_meeting_recordings + public_recordings)
  end

  def all_recordings
    (authored_recordings + recordings).uniq.sort_by { |rec| rec[:endTime] }.reverse
  end

  # Activates an account and initialize a users main room
  def activate
    update_attribute(:phone_verified, true)
    update_attribute(:activated_at, Time.zone.now)
    save
  end

  def activated?
    return true unless Rails.configuration.enable_sms_verification
    return true if self.simple_user?
    phone_verified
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

  def secondary_meetings
    secondary = (meetings - [default_meeting])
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

  def allowed_to_send_new_pin_for_action?(action)
    return true unless pins.any?
    last_pin = pins.where(action_type: action).last
    return true if last_pin.error_message.present?
    return true if last_pin.created_at <= Time.now - User::Pin::SMS_DELIVERY_DELAY_IN_MINUTES.minutes
    false
  end

  def save_password(opts)
    self.password = opts[:password]
    self.password_confirmation = opts[:password_confirmation]
    save(validate: false)
  end

  def add_subscriber(user)
    return unless user.present?
    return unless tutor?
    return if self == user
    return if has_subscriber?(user)
    pupil_subscriptions.create(user_id: user.id)
  end

  def has_subscriber?(user)
    return false unless user.present?
    pupil_subscriptions.find_by_user_id(user.id).present?
  end
  
  def has_subscription_for?(user:)
    pupil_subscriptions.exists?(user_id: user.id) ||
    tutor_subscriptions.exists?(tutor_id: user.id)
  end  

  def approve_invitation(invitation)
    return unless invitation
    invitation.tutor.add_subscriber(self)
    invitation.group.add_members([self.id]) if invitation.group.present?
    invitation.notification&.destroy
    invitation.destroy unless invitation.invite_by_link?
  end

  def chat
    @chat ||= Chat::Base.new(user: self)
  end

  def refuse_invitation(invitation)
    invitation.notification&.destroy
    invitation.destroy
  end

  def show_become_tutor_link?
    return false if tutor?
    return false if school_pupil?
    PotentialTutor.find_by_user_id(self.id).blank?
  end

  def create_personal_page
    return true if page.present?
    subdomain = Translit.convert(self.last_name.downcase.gsub(" ", ""), :english).gsub("'", "").gsub("#", "")
    subdomain_default = [subdomain, "#{(0...6).map { (65 + rand(26)).chr }.join.downcase}"].join("-")
    subdomain = subdomain_default if PersonalPage.exists?(subdomain: subdomain)
    subdomain = subdomain_default unless subdomain.match(/\A[a-z]+[a-z\d\-]*\z/).present?
    personal_page = build_page(subdomain: subdomain)
    personal_page.save
  end

  def create_tutor_profile
    return true if profile.present?
    create_profile
  end
  
  def update_language(language)
    update_attributes(language: language) if I18n.available_locales.map(&:to_s).include?(language)
  end
  
  def document_file_size_limit
    tutor? ? profile.document_size_limit : 0.1 # 100 MB for pupils
  end
  
  def online!
    update_attributes(online: true)
  end
  
  def offline!
    update_attributes(online: false)
  end
  
  def file_storage_limit_in_bytes
    file_storage_limit * 1024 * 1024 * 1024
  end  
  
  def used_storage_space
    #we consider only not sent by pupils files 
    files_to_consider = files.left_joins(:user_homework_submission_attachments)
                         .includes(:content)
                         .where(user_homework_submission_attachments: {attachable_id: nil})
    
    used_space = files_to_consider.map { |f| f.content&.file_size }.compact.sum
    #used_space = videos.kept.sum(:file_size) + documents.kept.sum(:file_size) 
    
    return file_storage_limit_in_bytes if used_space > file_storage_limit_in_bytes
    used_space    
  end
  
  def skip_phone_verification?
    return true if self.simple_user?
    return true unless self.phone_e164.present?
    country = Phonelib.parse(self.phone_e164).country
    return true if ["BY", "KZ"].include?(country)
    false
  end  
   
  private
  
    def not_simple_user
      !self.simple_user
    end
    
    def set_uid
      self.uid = random_user_uid if self.uid.blank?
    end  

    def sanitize_phone
      return unless phone
      self.phone.gsub!(/\s+/, "")
    end

    def set_phone_e164
      cphone = Phonelib.parse(self.phone)
      update_attributes(phone_e164: cphone.e164, 
                        phone_verified: skip_phone_verification?)
                        
      SmsService.new({ user: self, 
                       action_type: "activate_account" })
                .perform unless skip_phone_verification?
    end

    def create_reset_activation_digest(token)
      # Create the digest and persist it.
      self.activation_digest = User.digest(token)
      save
      token
    end
    
    def generate_token(column)
	    begin 
		    self[column] = SecureRandom.urlsafe_base64
	    end while User.exists?(column => self[column])
    end  

    def phone_uniqueness
      cphone = Phonelib.parse(self.phone)
      return unless cphone.valid?
      users_scope = User.where(phone_e164: cphone.e164)
      users_scope = users_scope.where.not(id: self.id) unless new_record?
      errors.add(:phone, I18n.t("user.phone.has_already_been_taken")) if users_scope.any?
    end

    def get_recordings(meetings, only_public=false)
      pag_num = Rails.configuration.pagination_number

      meeting_list  = meetings
      return [] if meeting_list.empty?

      pag_loops = meeting_list.length / pag_num - 1

      res = { recordings: [] }

      (0..pag_loops).each do |i|
        pag_meetings = meeting_list[pag_num * i, pag_num]

        # bbb.get_recordings returns an object
        # take only the array portion of the object that is returned
        full_res = bbb.get_recordings(meetingID: pag_meetings.pluck(:bbb_id))
        res[:recordings].push(*full_res[:recordings])
      end

      last_pag_meeting = meeting_list[pag_num * (pag_loops + 1), meeting_list.length % pag_num]
      
      unless last_pag_meeting.blank?
        full_res = bbb.get_recordings(meetingID: last_pag_meeting.pluck(:bbb_id))
        res[:recordings].push(*full_res[:recordings])
      end  

      return format_recordings(res, meetings).select { |r| r[:metadata][:"gl-listed"] == "true" } if only_public
      format_recordings(res, meetings)  
    end  
end
