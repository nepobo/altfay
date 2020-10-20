namespace :videos_and_documents do
  desc "Create files basing on videos and documents"
  task migrate: :environment do
    User::Video.all.each do |video|
      folder = video.user.file_folders.find_by_name video.category&.title
      file = User::FileFolder.new({name: category.title,
                                 user_id: category.user_id,
                                 ancestry: category.ancestry})
      if folder.save
        puts "Video #{category.title}, #{category.id} - OK"
      else 
        puts "Video #{category.title}, #{category.id} - FAILED"
      end                                 
    end
    User::DocumentCategory.all.each do |category|
      folder = User::FileFolder.new({name: category.title,
                                 user_id: category.user_id,
                                 ancestry: category.ancestry})
      if folder.save
        puts "Document #{category.title}, #{category.id} - OK"
      else 
        puts "Document #{category.title}, #{category.id} - FAILED"
      end                                 
    end  
  end
end    