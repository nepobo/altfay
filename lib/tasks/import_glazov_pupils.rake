namespace :pupils do
  desc "Import school pupils"
  task import_glazov: :environment do
    file = Roo::Spreadsheet.open("#{Rails.root.to_s}/lib/tasks/school8.ods")
    logger = Logger.new("log/glazov8.log")
    error_logger = Logger.new("log/glazov8_errors.log")
    company = Company.find 6
    not_found_groups = []
    users_not_added = []
    sheet = file.sheet(0)
    i = 0
    sheet.each do |hash|
      group_name = hash[0].include?('10') ? hash[0].strip : hash[0].gsub(' ','').downcase.strip 
      group = company.groups.where(name: group_name).first
      not_found_groups << group_name unless group.present?
      next unless group
      last_name = hash[1]
      first_name = hash[2]
      charset = ("a".."z").to_a - %w(b i l o s) + ("2".."9").to_a - %w(5 8)
      password = (0...6).map { charset.to_a[rand(charset.size)] }.join
      puts "#{group.name} #{first_name} #{last_name} #{password}"
      registration = Company::Registration.new({
          first_name: first_name,
          last_name: last_name,
          language: "ru",
          time_zone: "Samara",
          company_id: company.id,
          accepted_terms: true,
          company_role: "pupil",
          group_ids: group.id,
          password: password,
          password_confirmation: password
        })
      if registration.register
        i += 1
        puts "user added :"
        registration.user.username
        puts "#{group.name} - #{registration.first_name} #{registration.last_name}"
        logger.info "#{group.name} #{registration.first_name} #{registration.last_name} #{registration.user.username} #{password}"
      else 
        users_not_added << "#{group.name} - #{registration.first_name} #{registration.last_name}" 
        puts "user is not added:"
        puts "#{group.name} - #{registration.first_name} #{registration.last_name}"
        error_logger.info "#{group.name} #{registration.first_name} #{registration.last_name} #{password}"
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