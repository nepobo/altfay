namespace :perm do

  desc "Import user id school pupils from backup to file"
  task import_from_backup: :environment do
    file_name = "#{Rails.root.to_s}/lib/tasks/perm_user_ids.txt"
    company = 2
    group_name = '11а'
    group = Group.find_by(company_id: company , name: group_name)
    members = Group::Member.where(group_id: group.id) if group
    File.open(file_name, 'w') do |file|
      members.each do |member|
        file.puts "#{member.user_id}"
      end
    end
    puts "В файл записаны id #{members.count} пользователей из группы #{group.name} школы c id #{company}"
    if File.exist? file_name
      File.foreach(file_name) do |line|
        puts line
      end
    end
  end

  desc "Import school pupils from file with user id"
  task import_from_file: :environment do
    file_name = "#{Rails.root.to_s}/lib/tasks/perm_user_ids.txt"
    company = 6
    group_name = '11а'
    group = Group.find_by(company_id: company , name: group_name)
    if group
      user_ids = []
      if File.exist? file_name
        File.foreach(file_name) do |line|
          user_ids << line.to_i
        end
      end
      puts user_ids
      puts user_ids.count
      group.add_members(user_ids) unless user_ids.count == 0
    else
      puts "Group #{group_name} not found in company #{company}"
    end
  end
end
