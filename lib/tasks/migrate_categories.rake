namespace :categories do
  desc "Migrate categories to folders"
  task migrate: :environment do
    User::VideoCategory.roots.each do |category|
      folder = create_folder(category)
      category.children.each do |sub_cat|
        sub_folder = create_folder(sub_cat, folder)
        sub_cat.children.each do |sub_sub_cat|
          create_folder(sub_sub_cat, sub_folder)
        end
      end  
    end
    
    User::DocumentCategory.roots.each do |category|
      folder = create_folder(category)
      category.children.each do |sub_cat|
        sub_folder = create_folder(sub_cat, folder)
        sub_cat.children.each do |sub_sub_cat|
          create_folder(sub_sub_cat, sub_folder)
        end
      end  
    end 
  end
end

def create_folder(source, parent=nil)
  folder = User::FileFolder.new({name: source.title,
                                 user_id: source.user_id,
                                 ancestry: parent&.id,
                                 category_id: source.id,
                                 category_type: source.class.name})
  if folder.save
    puts "#{source.class.name} #{source.title}, #{source.id} - OK"
  else 
    puts "#{source.class.name} #{category.title}, #{source.id} - FAILED"
  end
  folder
end   