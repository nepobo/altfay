namespace :newyear do

  desc "Show all class of Company"
  task :showclass, [:company_name] => [:environment] do |task, args|
    company = Company.find_by(name: args[:company_name])
    if company
      company_school_class = Company::CompanyGroup.where(company_id: company.id)
      puts "В #{args[:company_name]} есть следующие классы:"

      company_school_class.each do |c|
        puts c.name
      end

    else
      puts "Компании '#{args[:company_name]}' нет в базе!"
    end
  end

  desc "Changing name of school classes(+1) when the new school year started"
  task :classplus, [:company_name] => [:environment] do |task, args|
    company = Company.find_by(name: args[:company_name])
    if company
      company_school_class = Company::CompanyGroup.where(company_id: company.id)
      puts "В #{args[:company_name]} есть следующие классы:"

      company_school_class.each do |c|
        puts c.name
      end

      company_school_class.each do |c|
        num_p = c.name.gsub(/\D/,'').to_i+1
        sym_p = c.name.gsub(/\d/,'')
        c.name = num_p.to_s+sym_p
        c.save
      end

      school_class = Group.where(company_id: company.id)

      school_class.each do |c|
        num_p = c.name.gsub(/\D/,'').to_i+1
        sym_p = c.name.gsub(/\d/,'')
        c.name = num_p.to_s+sym_p
        c.save
      end

      puts "Переход на новый учебный год был выполнен"
      puts "Теперь ваши классы такие:"
      company_school_class.each do |c|
        puts c.name
      end
    else
      puts "Компании '#{args[:company_name]}' нет в базе!"
    end
  end

  desc "Removing class when the new school year started"
  task :removeclass, [:company_name, :class_name] => [:environment] do |task, args|
    company = Company.find_by(name: args[:company_name])
    if company
      company_school_class = Company::CompanyGroup.where(company_id: company.id)
      puts "В #{args[:company_name]} есть следующие классы:"

      company_school_class.each do |c|
        puts c.name
      end

      puts "Удаляем всех учителей и учеников из класса #{args[:class_name]}:"
      delclass = Group.find_by(company_id: company.id, name: args[:class_name])
      if delclass
        members = Group::Member.where(group_id: delclass.id)

        members.each do |m|
          puts "#{m.group_id} - #{m.role}"
        end

        puts "Класс #{args[:class_name]} удален из базы Групп"
        members.destroy_all
        delclass.destroy
      else
        puts "Такого класса нет в базе Групп"
      end

      delcompany_class = Company::CompanyGroup.find_by(company_id: company.id, name: args[:class_name])
      if delcompany_class
        company_members = Company::CompanyGroup::Member.where(group_id: delcompany_class.id)

        company_members.each do |m|
          puts "#{m.group_id}"
        end

        puts "Класс #{args[:class_name]} удален из базы Компании"
        company_members.destroy_all
        delcompany_class.destroy
      else
        puts "Такого класса нет в базе Компании"
      end

    else
      puts "Компании '#{args[:company_name]}' нет в базе!"
    end
  end
end
