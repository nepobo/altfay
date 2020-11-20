namespace :pupils do
  desc "Import school pupils"
  task import: :environment do
    file = Roo::Spreadsheet.open("#{Rails.root.to_s}/lib/tasks/pupils.ods")
    logger = Logger.new("log/perm81.log")
    company = Company.find 2
    not_found_groups = []
    users_not_added = []
    i = 0
    file.each_with_pagename do |name, sheet|
      group = company.groups.where(name: name.downcase).first
      not_found_groups << name unless group.present?
      next unless group
      logger.info group.name
      sheet.each do |hash|
        next if hash[1] == "Фамилия"
        last_name = hash[1]
        first_name = [hash[2], hash[3]].join(" ")
        charset = ("a".."z").to_a - %w(b i l o s) + ("2".."9").to_a - %w(5 8)
        password = (0...6).map { charset.to_a[rand(charset.size)] }.join
        registration = SchoolRegistration.new({
            first_name: first_name,
            last_name: last_name,
            username: "student#{i}",
            language: "ru",
            time_zone: "Ekaterinburg",
            company_id: company.id,
            accepted_terms: true,
            company_role: "pupil",
            company_group_id: group.id,
            password: password,
            password_confirmation: password,
            name: password
          })
        if registration.register
          i += 1
          puts "user added :"
          puts "#{group.name} - #{registration.first_name} #{registration.last_name}" 
          logger.info "#{registration.first_name} #{registration.last_name} #{registration.username} #{password}"
        else 
          users_not_added << "#{group.name} - #{registration.first_name} #{registration.last_name}" 
          puts "user is not added:"
          puts "#{group.name} - #{registration.first_name} #{registration.last_name}"
          logger.error "#{registration.first_name} #{registration.last_name} #{registration.username} #{password}"
        end   
      end
    end
    puts "not added groups: "
    puts not_found_groups.inspect
    puts "not added users: "
    puts users_not_added.inspect
    logger.error "not added groups: #{not_found_groups.inspect}"
    logger.error "not added users: #{users_not_added.inspect}"
  end
end