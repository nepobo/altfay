namespace :school_groups do
  desc "check members in school groups"
  task check: :environment do
    company = Company.find 2
    company.groups.each do |group|
      group.users.each do |user|
        group.user_groups.each do |user_group|
          unless user_group.users.include?(user)
            puts "#{user.id} - #{user.full_name} - #{group.name} - #{user_group.name}"
          end  
        end  
      end  
    end  
  end
end