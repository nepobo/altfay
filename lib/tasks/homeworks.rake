namespace :homeworks do

  School = 2
  Old = "31/07/2021"

  desc 'deleete all old homeworks for schoole'
  task delete: :environment do
    groups = Group.includes(:homeworks).where(company_id: School)
    groups.each do |group|
      puts group.name
      group.homeworks.each do |homework|
        if homework.updated_at < Old.to_date
          puts " ->#{homework.title} was delete from HomeworkGroup table" if HomeworkGroup.where(homework_id: homework.id).delete_all
          puts " ->#{homework.title} was delete from Homework table" if homework.delete
        end
      end
    end
  end

  desc 'show all old homeworks for school'
  task show: :environment do
    puts "List of homeworks early than #{Old} for company with id=#{School}"
    groups = Group.includes(:homeworks).where(company_id: School)
    groups.each do |group|
      puts group.name
      group.homeworks.each do |homework|
        puts " ->#{homework.updated_at.strftime("%d-%m-%Y:")} #{homework.title}" if homework.updated_at < Old.to_date
      end
    end
  end
end