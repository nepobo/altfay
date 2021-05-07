require 'bbb_api'

class Meeting < ApplicationRecord
  include ::APIConcern
  include ::UidConcern
  include ::BbbApi
  include ActiveModel::Dirty
  
  META_LISTED = "gl-listed"
  
  attr_accessor :orig_start_time
  
  serialize :recurring, Hash
  
  enum access_mode: [ :public, 
                      :for_pupils,
                      :for_groups,
                      :registration ], _prefix: :access
      
  belongs_to :owner, class_name: 'User', foreign_key: :user_id
  belongs_to :creator, class_name: 'User', required: false
  belongs_to :group, class_name: 'User::Group', required: false
  belongs_to :conversation, class_name: 'Chat::Conversation', 
                            foreign_key: :chat_conversation_id,
                            required: false
                            
  belongs_to :company_group, class_name: 'Company::Group', 
                             foreign_key: :company_group_id,
                             required: false

  has_many :meeting_participants, 
           class_name: 'Meeting::Participant', 
           dependent: :destroy
           
  has_many :participants, 
           through: :meeting_participants, 
           source: :user
           
  has_many :meeting_groups, 
           class_name: 'Meeting::Group', 
           dependent: :destroy
           
  has_many :groups, through: :meeting_groups
  
  has_many :attendees, 
           class_name: 'Meeting::Attendee', 
           dependent: :destroy
           
  has_many :sessions,
           class_name: 'Meeting::Session',
           dependent: :nullify
           
  has_many :meeting_recordings,
           class_name: 'Meeting::Recording',
           dependent: :nullify  
  
  before_save :set_start_time
  before_create :setup
  after_save :check_subscriptions
  #before_destroy :delete_all_recordings

  validates :name, presence: true
  validates :bbb_id, uniqueness: true
  validates :participant_ids, presence: true, if: :need_participants_validation
  validates :group_ids, presence: true, if: :need_groups_validation
  
  scope :upcoming, -> { where("start_time >= ? OR recurring IS NOT NULL", 
                               Date.current.beginning_of_month) }
  scope :previous, -> { where("start_time < ?", Time.current) }
  scope :owned_by, -> (tutor_ids) { where(user_id: tutor_ids) }
  scope :ordered, -> { order(start_time: :asc) }
  scope :descending, -> { order(start_time: :desc) }
  scope :started_today, -> { where(last_session: (Time.current.beginning_of_day..Time.current.end_of_day)) }
  scope :ordered_by_last_session, -> { order(last_session: :desc) }
  scope :with_name, 
        -> (query) { where("lower(name) LIKE ?", "%#{query.try(:downcase)}%") }
  scope :not_default, -> { where(default: nil) }             
  
  alias_method :meeting_attendees, :attendees
  
  def self.started
    started_today.ordered_by_last_session.take(3).select { |m| m.running? }
  end
  
  def self.for_groups(group_ids)
    joins(:meeting_groups)
    .where(meeting_groups: { user_group_id: group_ids })
  end
  
  def self.for_last_month
    where('start_time >= ? AND start_time <= ?', 
          Time.current - 1.month, Time.current + 1.week)
  end  
  
  def to_param
    uid
  end
  
  def recurring=(value)
    if RecurringSelect.is_valid_rule?(value)
      super(RecurringSelect.dirty_hash_to_rule(value).try(:to_hash))
    else
      super(nil)
    end    
  end
  
  def rule
    IceCube::Rule.from_hash recurring
  end
  
  def schedule_rule_title
    return I18n.t('meeting.one_time_meeting') if recurring.empty?
    rule.to_s
  rescue => e 
    logger.error e
    "-"
  end  
  
  def schedule(start)
    schedule = IceCube::Schedule.new(start)
    schedule.add_recurrence_rule(rule)
    schedule
  end  
  
  def calendar_events(start_date, end_date)
    return [self] if recurring.empty?
    schedule(start_date).occurrences(end_date).map do |date|
      hour = start_time.hour
      minutes = start_time.min
      stime = date + hour.hours + minutes.minutes
      Meeting.new(id: id, uid: uid, name: name, start_time: stime, 
                  orig_start_time: start_time, user_id: user_id, 
                  description: description, bbb_id: bbb_id)
    end   
  end
    
  def owned_by?(user)
    return false if user.nil?
    owner == user
  end
  
  def can_managed_by?(user)
    return false if user.nil?
    [owner, creator].include?(user)
  end
  
  def running?
    bbb.is_meeting_running?(bbb_id)
  end
    
  # Determines the invite path for the meeting.
  def invite_path(date=nil)
    path = "#{Rails.configuration.relative_url_root}/meetings/#{CGI.escape(uid)}"
    return path if date.blank? || self.recurring.blank?
    path.concat("?date=#{date}")
  end
  
  def invite_url
    [Rails.configuration.base_url, invite_path].join
  end  
  
  # Creates a meeting on the BigBlueButton server.
  def start_session(options = {})
    create_options = {
      record: options[:meeting_recorded].to_s,
      logoutURL: options[:meeting_logout_url] || '',
      moderatorPW: moderator_pw,
      attendeePW: attendee_pw,
      moderatorOnlyMessage: options[:moderator_message],
      muteOnStart: options[:mute_on_start] || false,
      welcome: I18n.t('meeting.wellcome_text', meeting_name: self.name),
      autoStartRecording: owner.school_tutor? && owner.company&.record_all_meetings,
      "meta_#{META_LISTED}": false,
    }
    
    # Send the create request.
    begin
      meeting = bbb.create_meeting(name, bbb_id, create_options)
      unless sessions.exists?(bbb_meeting_id: meeting[:internalMeetingID])
        session = sessions.create(bbb_meeting_id: meeting[:internalMeetingID])
        session.add_attendee(owner)
      end  
    rescue BigBlueButton::BigBlueButtonException => exc
      puts "BigBlueButton failed on create: #{exc.key}: #{exc.message}"
      raise exc
    end
  end

  # Returns a URL to join a user into a meeting.
  def join_path(name, options = {}, uid = nil)
    # Create the meeting, even if it's running
    start_session(options)

    # Set meeting options.
    options[:meeting_logout_url] ||= nil
    options[:moderator_message] ||= ''
    options[:user_is_moderator] ||= false
    options[:meeting_recorded] ||= false

    return call_invalid_res unless bbb

    # Get the meeting info.
    meeting_info = bbb.get_meeting_info(bbb_id, nil)

    # Determine the password to use when joining.
    password = if options[:user_is_moderator]
      meeting_info[:moderatorPW]
    else
      meeting_info[:attendeePW]
    end

    # Generate the join URL.
    join_opts = {}
    join_opts[:userID] = uid if uid
    join_opts[:joinViaHtml5] = true
    if owner.school_tutor?
      join_opts["userdata-bbb_listen_only_mode"] = owner.company.allow_listen_only_mode 
    end                                             

    bbb.join_meeting_url(bbb_id, name, password, join_opts)
  end

  # Notify waiting users that a meeting has started.
  def notify_waiting
    ActionCable.server.broadcast("#{uid}_waiting_channel", action: "started")
  end

  # Retrieves all the users in a room.
  def bbb_participants
    res = bbb.get_meeting_info(bbb_id, nil)
    res[:attendees].map do |att|
      User.find_by(uid: att[:userID])
    end
  rescue BigBlueButton::BigBlueButtonException
    # The meeting is most likely not running.
    []
  end

  # Fetches all recordings for a meeting.
  def recordings
    res = bbb.get_recordings(meetingID: bbb_id)

    format_recordings(res, [self])
  end

  # Fetches a meeting public recordings.
  def public_recordings
    recordings.select { |r| r[:metadata][:"gl-listed"] == "true" }
  end

  def update_recording(record_id, meta)
    meta[:recordID] = record_id
    bbb.send_api_request("updateRecordings", meta)
  end

  # Deletes a recording from a room.
  def delete_recording(record_id)
    bbb.delete_recordings(record_id)
  end
  
  def public_meeting?
    access_public?
  end  
      
  def has_attendee?(user)
    return false unless user
    attendees.exists?(user_id: user.id)
  end  
  
  def accessible_for?(user)
    return true if user == owner
    return true if access_public?
    return true if user.company_admin? && 
                   user.curated_company_employees.include?(owner)
    return participants.where(id: user.id).present? if (access_for_pupils? || 
                                                        access_registration?)
    User.members_of_groups(groups.pluck(:id)).include?(user)
  end
  
  #def can_be_edited_by?(user)
  #  return true if user == owner
  #  return true if user.company_admin? && 
  #                   user.curated_company_employees.include?(owner)
  #end
  
  def send_new_meeting_notifications
    return if dont_send_notifications
    SendNewMeetingEmailJob.perform_async(current_participants, self)
    unless owner == creator 
      MeetingMailer.new_meeting_email_for_tutor(self, owner).deliver_now
    end  
  end
  
  def grouped_attendees
    attendees.group_by { |a| a.created_at.to_date.to_s }       
  end
  
  def register(candidate:)
    return false unless candidate
    return true if owned_by?(candidate)
    return true if participants.include?(candidate)
    participant = meeting_participants.new(user_id: candidate.id)
    owner.add_subscriber(candidate)
    participant.save
  end
    
  private
  
  def need_to_send_updated_notification
    @start_time_changed
  end  
  
  def need_participants_validation
    return true if access_for_pupils?
    false
  end
  
  def need_groups_validation
    return true if access_for_groups?
    false
  end  
  
  def dont_send_notifications
    self.default? #|| !self.send_email
  end  
  
  # Generates a uid for the meeting and BigBlueButton.  
  def setup
    self.uid = random_uid
    self.bbb_id = Digest::SHA1.hexdigest(Rails.application.secrets[:secret_key_base] + 
                                         Time.now.to_i.to_s + 
                                         rand(100000).to_s).to_s
    self.moderator_pw = RandomPassword.generate(length: 12)
    self.attendee_pw = RandomPassword.generate(length: 12)
  end
  
  def set_start_time
    @start_time_changed = !new_record? && start_time_changed?
    self.time_zone = owner.time_zone
    #Time.zone = self.time_zone
    self.start_time = Time.zone.local_to_utc(self.start_time)
    #Time.zone = owner.time_zone
  end  
  
  # Deletes all recordings associated with the meeting.
  def delete_all_recordings
    record_ids = recordings.map { |r| r[:recordID] }
    delete_recording(record_ids) unless record_ids.empty?
  end
  
  def check_subscriptions
    return unless participants.any?
    participants_without_subscription = participants.where.not(id: owner.pupils.pluck(:id))
    participants_without_subscription.each do |p|
      owner.pupil_subscriptions.create(user_id: p.id)
    end  
  end 
  
  def current_participants
     return owner.contacts if access_public?
     return participants if access_for_pupils?
     User.members_of_groups(groups.pluck(:id))
  end
  
  def send_meeting_canceled_notifications
    return if dont_send_notifications
    SendCanceledMeetingEmailJob.perform_async(current_participants, self)
  end
  
  def send_meeting_updated_notifications
    return if dont_send_notifications
    SendUpdatedMeetingEmailJob.perform_async(current_participants, self)
  end
end  
