namespace :videos_and_documents do
  desc "Create files basing on videos and documents"
  task migrate: :environment do
    User::Video.all.each do |video|
      user = video.owner
      folder = user.file_folders.find_by_name video.category&.title
      file = user.files.new({user_id: user.id,
                             content_id: video.id,
                             content_type: "User::Video",
                             position: video.position,
                             name: video.title})
      file.folder_id = folder.id if folder
      if file.save
        puts "File #{video.title} - OK"
      else
        puts file.errors.full_messages 
        puts "File #{video.title} - FAILED"
      end                                 
    end
    User::Document.all.each do |document|
      user = document.owner
      folder = user.file_folders.find_by_name document.category&.title
      file = user.files.new({user_id: user.id,
                             content_id: document.id,
                             content_type: "User::Document",
                             name: document.title})
      file.folder_id = folder.id if folder
      if file.save
        puts "File #{document.title} - OK"
      else 
        puts "File #{document.title} - FAILED"
      end                                 
    end 
  end
end    
