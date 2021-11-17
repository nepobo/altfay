namespace :homeworks do

  SCHOOL_ID = 2
  OLD_DATE = "31/07/2021"

  desc 'deleete all old homeworks for schoole'
  task delete: :environment do
    groups = Group.includes(:homeworks).where(company_id: SCHOOL_ID)
    groups.each do |group|
      puts group.name
      group.homeworks.each do |homework|
        if homework.created_at < OLD_DATE.to_date
          puts " ->#{homework.title} was delete from HomeworkGroup table" if HomeworkGroup.where(homework_id: homework.id).delete_all
          puts " ->#{homework.title} was delete from Homework table" if homework.delete
        end
      end
    end
  end

  desc 'show all old homeworks for school'
  task show: :environment do
    puts "List of homeworks early than #{OLD_DATE} for company with id=#{SCHOOL_ID}"
    groups = Group.includes(:homeworks).where(company_id: SCHOOL_ID)
    groups.each do |group|
      puts group.name
      group.homeworks.each do |homework|
        puts " ->#{homework.updated_at.strftime("%d-%m-%Y:")} #{homework.title}" if homework.updated_at < OLD_DATE.to_date
      end
    end
  end
end