class User::CreateConversationFile 
  
  attr_reader :opts, :user, :conversation
  
  def initialize(user, conversation, opts)
    @user = user
    @opts = opts
    @conversation = conversation
  end
  
  def perform
    return nil unless conversation
    ActiveRecord::Base.transaction do
      file_owner = find_owner
      
      content = if opts[:file_type].include?("video") 
        file_owner.videos.new(opts.except(:folder_id))
      else 
        file_owner.documents.new(opts.except(:folder_id))
      end
      content.save!
      
      file = file_owner.files
                       .new({content_id: content.id,
                             content_type: content.class.name,
                             name: content.file_orig_name,
                             creator_id: user.id})
      
      chat_folder = find_or_create_folder(file_owner)
      file.folder_id = chat_folder.id if chat_folder
      
      file.save!
      file
    end 
  end
  
  private 
  
  def find_owner
    # only tutor can create group conversations
    admin = conversation.admin
    return admin if conversation.mode_group?
    return admin if conversation.mode_direct? && admin.tutor?                            
    conversation.participants.select {|p| p.tutor? }.first
  end
  
  def find_or_create_folder(owner)
    owner.reload
    return conversation.folder if conversation.folder.present?
    
    root_folder = find_or_create_root_chat_folder(owner)
    
    folder = owner.file_folders.new({name: conversation.name_for(owner),
                                     conversation_folder: true,
                                     parent_id: root_folder.id,
                                     chat_conversation_id: conversation.id})
    folder.save!
    folder
  end
  
  def find_or_create_root_chat_folder(owner)
    owner.reload
    folder = owner.file_folders.roots.where(conversation_folder: true).first
    return folder if folder
    folder = owner.file_folders.new({name: I18n.t("folder.chat_files"),
                                     conversation_folder: true})
    folder.save!
    folder                                 
  end  
    
end 