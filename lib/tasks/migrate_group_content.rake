namespace :group_content do
  desc "Migrate group content"
  task migrate: :environment do
    User::Group::Content.all.each do |content|
      new_content = User::Group::Content.new(group_id: content.group_id)
      if content.contentable_type == "User::VideoCategory"
        owner = content.group.owner
        folder = owner.file_folders.find_by_name content.contentable.title
        unless folder
          puts "unable to find folder: #{content.contentable.title} - #{owner.id}"
          next
        end
        new_content.contentable_type = "User::FileFolder"  
        new_content.contentable_id = folder.id
      else
        owner = content.group.owner
        file = owner.files.where(content_id: content.contentable_id).first
        unless file
          puts "unable to find file: #{content.contentable&.title} - #{owner.id}"
          next
        end
        new_content.contentable_type = "User::File"  
        new_content.contentable_id = file.id
      end  
      if new_content.save
        puts "Group - #{content.group.id}, content - #{content.id} - OK"
      else
        puts content.errors.full_messages 
        puts "Group - #{content.group.id}, content - #{content.id} - FAILED"
      end                                 
    end
  end
end    
