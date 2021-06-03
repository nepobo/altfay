namespace :company_groups do
  task migrate: :environment do
    Company::CompanyGroup.all.each do |company_group|
      group = Group.new(company_id: company_group.company_id,
                        name: company_group.name,
                        company_group_id: company_group.id,
                        description: company_group.description)
      if group.save
        puts "processing #{group.name}"
        group.add_members(company_group.members.pluck(:user_id))  
      else
        puts "unable to create group #{group.name}"
        next
      end
      
      puts "migrating homeworks..."
      company_group.user_groups.each do |user_group|
        user_group.homework_groups.each do |hg|
          group.homework_groups.create(homework_id: hg.homework_id)
        end  
      end 
      
      puts "migrating meetings..."
      company_group.user_groups.each do |user_group|
        user_group.meeting_groups.each do |mg|
          group.meeting_groups.create(meeting_id: mg.meeting_id)
        end  
      end
      
      puts "migrating assignments..."
      company_group.assignments.each do |assignment|
        group.add_members([assignment.user_id], Group::Member.roles[:teacher])
      end 
      
      puts "migrating conversations..."
      company_group.user_groups.each do |user_group|
        user_group.conversation_groups.each do |cg|
          group.conversation_groups.create(chat_conversation_id: cg.chat_conversation_id)
        end  
      end    
    end  
  end
  
  task clean: :environment do
    groups = Group.where(company_id: nil)
                  .where
                  .not(user_id: nil, company_group_id: nil)
    groups.destroy_all             
  end
  
  task update_homework_groups: :environment do
    Storage::Folder.where(homeworks_folder: true).each do |folder|
      folder.descendants.update_all(homeworks_folder: true)
    end             
  end  
end    