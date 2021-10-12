class Group < ApplicationRecord
  include Discard::Model
  # default_scope -> { kept }

  belongs_to :owner, class_name: 'User',
                     foreign_key: :user_id,
                     required: false
                     
  belongs_to :company, required: false                   
                                          
  #belongs_to :company_group, class_name: 'Company::Group', 
  #                           required: false
                               
  has_many :members, class_name: 'Group::Member',
                     dependent: :destroy
                     
  has_many :pupil_members, -> { where(role: Group::Member.roles[:pupil]) },
                           class_name: 'Group::Member'

  has_many :teacher_members, -> { where(role: Group::Member.roles[:teacher]) },
                            class_name: 'Group::Member'                           
                     
  has_many :admin_members, -> { where(role: Group::Member.roles[:admin]) },
                           class_name: 'Group::Member'
  
  has_many :users, through: :members
  has_many :pupils, through: :pupil_members, source: :user
  has_many :teachers, through: :teacher_members, source: :user
  has_many :admins, through: :admin_members, source: :user
  
  has_many :contents, class_name: 'Group::Content', 
                      dependent: :destroy
                      
  has_many :courses, through: :contents, 
                     source: :contentable,
                     source_type: 'Course::Entity'
                     
  has_many :course_liceses, class_name: 'Course::License',
                            foreign_key: :group_id,
                            dependent: :destroy
                                            
  has_many :members_imports, class_name: 'Group::MembersImport', 
                             foreign_key: :group_id,
                             dependent: :destroy
                               
  has_many :conversation_groups, class_name: 'Chat::ConversationGroup', 
                                 foreign_key: :user_group_id,
                                 dependent: :destroy
                                 
  has_many :conversations, through: :conversation_groups, 
                           class_name: 'Chat::Conversation'
                           
  has_many :homework_groups, class_name: 'HomeworkGroup',
                             dependent: :destroy                    
                             
  has_many :homeworks, through: :homework_groups
  
  has_many :meeting_groups, class_name: 'MeetingGroup',
                            foreign_key: :user_group_id,
                            dependent: :destroy       
  
  validates :name, presence: true
    
  scope :ordered, -> { order(:name) }
  scope :with_name, -> (name) { where("name ILIKE ?", "%#{name}%") }
  scope :exclude_group, -> (group) { where.not(id: group&.id) }                             
  
  def applicants
    return [] unless owner.tutor?
    owner.contacts.where.not(id: members.pluck(:user_id)).ordered
  end
    
  def add_members(user_ids, role = Group::Member.roles[:pupil])
    existing_user_ids = members.pluck(:user_id)
    user_ids.each do |u_id|
      next if u_id == self.user_id
      role = User.find(u_id).school_tutor? ? Group::Member.roles[:teacher] : Group::Member.roles[:pupil]
      members.create!(user_id: u_id,
                      role: role) unless existing_user_ids.include?(u_id)
      # add to conversation
      conversations.each do |conversation|
        user = User.find(u_id)
        next if conversation.participants.include?(user)
        conversation.participants << user
      end
    end
  end
  
  def delete_members(user_ids)
    members.where(user_id: user_ids).destroy_all
    return if conversations.blank?
    # remove from conversation
    convo_participants = Chat::ConversationParticipant
                         .where("chat_conversation_id IN (?) 
                                 AND user_id IN (?)", 
                                 conversation_ids, 
                                 user_ids)
    convo_participants.destroy_all                                                           
  end  
          
  def add_courses(course_ids)
    (course_ids - courses.pluck(:id)).each do |course_id|
      contents.create(contentable_id: course_id, 
                      contentable_type: "Course::Entity")
    end  
  end
        
  def delete_content(content_item_ids, content_type)
    contents.where("contentable_id IN (?) AND 
                    contentable_type = '#{content_type}'", 
                    content_item_ids).destroy_all
  end
  
  def delete_courses(course_ids)
    contents.where("contentable_id IN (?) AND 
                    contentable_type = 'Course::Entity'", course_ids)
            .destroy_all
  end
      
  def company_group?
    company.present?
  end
  
  def can_be_managed_by?(user)
    return true if owner == user
    return true if company && company == user.company
    false
  end    
end  
