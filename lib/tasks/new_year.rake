namespace :new_year do

  desc "Show all class of Company"
  task :show_groups, [:company_name] => [:environment] do |task, args|
    company = Company.find_by(name: args[:company_name])
    if company
      company_groups = Company::CompanyGroup.where(company_id: company.id)
      puts "List groups of  #{args[:company_name]}:"

      company_groups.each do |c|
        puts c.name
      end

    else
      puts "Company '#{args[:company_name]}' is not in DB!"
    end
  end

  desc "Changing name of school groups with numeric names (+1) when the new school year started"
  task :groups_plus, [:company_name] => [:environment] do |task, args|
    company = Company.find_by(name: args[:company_name])
    if company
      company_groups = Company::CompanyGroup.where(company_id: company.id)
      puts "List groups of #{args[:company_name]}:"

      company_groups.each do |c|
        puts c.name
      end

      company_groups.each do |c|
        num_p = c.name.gsub(/\D/,'').to_i+1
        sym_p = c.name.gsub(/\d/,'')
        c.name = num_p.to_s+sym_p
        c.save
      end

      group = Group.where(company_id: company.id)

      group.each do |c|
        num_p = c.name.gsub(/\D/,'').to_i+1
        sym_p = c.name.gsub(/\d/,'')
        c.name = num_p.to_s+sym_p
        c.save
      end

      puts "Groups was rename!"
      puts "New list of scholl groups:"
      company_groups.each do |c|
        puts c.name
      end
    else
      puts "Company '#{args[:company_name]}' is not in DB!"
    end
  end

  desc "Removing class when the new school year started"
  task :remove_group, [:company_name, :class_name] => [:environment] do |task, args|
    company = Company.find_by(name: args[:company_name])
    if company
      company_groups = Company::CompanyGroup.where(company_id: company.id)
      puts "List groups of  #{args[:company_name]}:"

      company_groups.each do |c|
        puts c.name
      end

      puts "Remove all teachers and pupils from group #{args[:class_name]}:"
      delete_group = Group.find_by(company_id: company.id, name: args[:class_name])
      if delete_group
        members = Group::Member.where(group_id: delete_group.id)

        members.each do |m|
          puts "#{m.group_id} - #{m.role}"
        end

        puts "Group #{args[:class_name]} removed from table Group"
        members.destroy_all
        delete_group.destroy
      else
        puts "Scholl group is not in table Group"
      end

      delete_company_group = Company::CompanyGroup.find_by(company_id: company.id, name: args[:class_name])
      if delete_company_group
        company_members = Company::CompanyGroup::Member.where(group_id: delete_company_group.id)

        company_members.each do |m|
          puts "#{m.group_id}"
        end

        puts "School group #{args[:class_name]} removed from DB Company"
        company_members.destroy_all
        delete_company_group.destroy
      else
        puts "Scholl group is not in table Company"
      end

    else
      puts "Company '#{args[:company_name]}' is not in DB!"
    end
  end
end
