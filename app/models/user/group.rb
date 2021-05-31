class User::Group < ApplicationRecord
  self.table_name = "user_groups"
  
  belongs_to :owner, class_name: 'User', 
                     foreign_key: :user_id
                     
  belongs_to :company_group, class_name: 'Company::Group', 
                             required: false
                             
  has_one  :meeting, dependent: :destroy
  
  has_many :members, class_name: 'User::Group::Member',
                     dependent: :destroy
  has_many :users, through: :members
  
  has_many :contents, class_name: 'User::Group::Content', 
                      dependent: :destroy
  has_many :documents, through: :contents, 
                       source: :contentable,
                       source_type: 'User::Document'
  has_many :document_categories, through: :contents, 
                                 source: :contentable,
                                 source_type: 'User::DocumentCategory'         
  has_many :videos, through: :contents, 
                    source: :contentable,
                    source_type: 'User::Video'
  has_many :video_categories, through: :contents, 
                              source: :contentable,
                              source_type: 'User::VideoCategory'
  has_many :files, through: :contents, 
                   source: :contentable,
                   source_type: 'User::File'
  has_many :folders, through: :contents, 
                     source: :contentable,
                     source_type: 'User::FileFolder'
  has_many :courses, through: :contents, 
                     source: :contentable,
                     source_type: 'Course::Entity'
  has_many :course_liceses, class_name: 'Course::License',
                            foreign_key: :group_id,
                            dependent: :destroy
                                            
  has_many :members_imports, class_name: 'User::Group::MembersImport', 
                             foreign_key: :group_id,
                             dependent: :destroy
                               
  has_many :conversation_groups, class_name: 'Chat::ConversationGroup', 
                                 foreign_key: :user_group_id,
                                 dependent: :destroy
                                 
  has_many :conversations, through: :conversation_groups, 
                           class_name: 'Chat::Conversation'
                           
  has_many :homework_groups, class_name: 'User::HomeworkGroup',
                             dependent: :destroy
                             
  has_many :homeworks, through: :homework_groups  

  validates :name, presence: true
  
  after_create :create_default_meeting
  
  scope :ordered, -> { order(:name) }
  scope :with_name, -> (name) { where("name ILIKE ?", "%#{name}%") }
  scope :exclude_group, -> (group) { where.not(id: group&.id) }
  scope :assigned_by_company, -> { where.not(company_group_id: nil) }
  scope :own, -> { where(company_group_id: nil) }                                  
  
  def applicants
    return [] unless owner.tutor?
    owner.contacts.where.not(id: members.pluck(:user_id)).ordered
  end
  
  def added_files
    f_ids = folders.map(&:id).compact
    folders.map { |folder| f_ids << folder.descendant_ids }
    User::File.joins(:owner)
      .where("user_files.folder_id IN (?) OR 
              user_files.id IN (?) AND user_files.user_id = ?", 
              f_ids.flatten.uniq, files.pluck(:id), owner.id)
      .uniq
  end
  
  def add_members(user_ids)
    existing_user_ids = members.pluck(:user_id)
    user_ids.each do |u_id|
      next if u_id == self.user_id
      members.create(user_id: u_id) unless existing_user_ids.include?(u_id)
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
    convo_participants = Chat::ConversationParticipant.where("chat_conversation_id IN (?) 
                                                              AND user_id IN (?)", 
                                                              conversation_ids, 
                                                              user_ids)
    convo_participants.destroy_all                                                           
  end  
  
  def add_documents(document_ids)
    existing_document_ids = documents.pluck(:id)
    document_ids.each do |document_id|
      next if existing_document_ids.include?(document_id)
      contents.create(contentable_id: document_id, 
                      contentable_type: "User::Document")
    end  
  end
      
  def add_files(file_ids)
    (file_ids - files.pluck(:id)).each do |file_id|
      contents.create(contentable_id: file_id, 
                      contentable_type: "User::File")
    end  
  end
  
  def add_courses(course_ids)
    (course_ids - courses.pluck(:id)).each do |course_id|
      contents.create(contentable_id: course_id, 
                      contentable_type: "Course::Entity")
    end  
  end
      
  def add_folders(new_folder_ids)
    (new_folder_ids - folder_ids).each do |folder_id|
      contents.create(contentable_id: folder_id, 
                      contentable_type: "User::FileFolder")
    end  
  end
  
  def delete_content(content_item_ids, content_type)
    contents.where("contentable_id IN (?) AND 
                    contentable_type = '#{content_type}'", 
                    find_deletable_content(content_item_ids, content_type)).destroy_all
  end
  
  def delete_courses(course_ids)
    contents.where("contentable_id IN (?) AND 
                    contentable_type = 'Course::Entity'", course_ids)
            .destroy_all
  end
  
  def folders_with_descendants
    f_ids = folders.map(&:id)
    folders.map { |folder| f_ids << folder.descendant_ids }
    User::FileFolder.where(id: f_ids.flatten.uniq) 
  end
  
  def create_default_meeting
    return unless owner.school_tutor?
    group_meeting = Meeting.new(group_id: self.id,
                                name: self.name, 
                                user_id: owner.id,
                                time_zone: owner.time_zone,
                                access_mode: Meeting.access_modes[:for_groups],
                                group_ids: [self.id])
    throw(:abort) unless group_meeting.save                       
  end 
  
  def company_group?
    self.company_group_id.present?
  end   
      
  private 
  
    def find_deletable_content(content_item_ids, content_type)
      cat_ids = if content_type == "User::VideoCategory"
        categories = owner.video_categories.where(id: content_item_ids)
        categories.map { |cat| [cat.id, cat.descendant_ids] }.flatten
      elsif content_type == "User::DocumentCategory"
        categories = owner.document_categories.where(id: content_item_ids)
        categories.map { |cat| [cat.id, cat.descendant_ids] }.flatten
      elsif content_type == "User::FileFolder"
        group_folders = owner.file_folders.where(id: content_item_ids)
        group_folders.map { |folder| [folder.id, folder.descendant_ids] }.flatten  
      else   
        content_item_ids
      end    
    end     
end  
