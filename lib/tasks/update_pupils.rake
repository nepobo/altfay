namespace :pupils do
  desc "update pupils names"
  task update: :environment do
    file = Roo::Spreadsheet.open("#{Rails.root.to_s}/lib/tasks/pupils_list.ods")
    company = Company.find 2
    users = company.users.with_role(:pupil)
    file.each_with_pagename do |name, sheet|
      sheet.each do |hash|
        next if hash[1].blank?
        first_name = hash[0]
        last_name = hash[2]
        username = hash[3]
        user = users.where(username: username).first
        #puts " #{username}, #{first_name}, #{last_name} "
        next if user.blank?
        user.update_attributes(first_name: first_name, last_name: last_name)
        puts "updated #{user.full_name}"
      end
    end
  end
end