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
      
      company_group.user_groups.each do |user_group|
        user_group.homework_groups.each do |hg|
          group.homework_groups.create(homework_id: hg.homework_id)
        end  
      end  
      
      company_group.assignments.each do |assignment|
        group.add_members([assignment.user_id], Group::Member.roles[:teacher])
      end     
    end  
  end
  
  #task remove_subscriptions: :environment do  
  #end  
end    