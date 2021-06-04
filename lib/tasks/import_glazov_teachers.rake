namespace :teachers do
  desc "Import school pupils"
  task import_glazov: :environment do
    file = Roo::Spreadsheet.open("#{Rails.root.to_s}/lib/tasks/glazov8_teachers.ods")
    logger = Logger.new("log/glazov8_teachers.log")
    error_logger = Logger.new("log/glazov8_teachers_errors.log")
    #company = Company.find 6
    not_found_groups = []
    users_not_added = []
    sheet = file.sheet(0)
    i = 0
    sheet.each do |hash|
      last_name = hash[0].strip
      first_name = [hash[1].strip, hash[2].strip].join(' ')
      charset = ("a".."z").to_a - %w(b i l o s) + ("2".."9").to_a - %w(5 8)
      password = (0...6).map { charset.to_a[rand(charset.size)] }.join
      puts "#{first_name} #{last_name} #{password}"
      next
      registration = Company::Registration.new({
          first_name: first_name,
          last_name: last_name,
          language: "ru",
          time_zone: "Samara",
          company_id: company.id,
          accepted_terms: true,
          company_role: "tutor",
          password: password,
          password_confirmation: password
        })
      if registration.register
        i += 1
        puts "user added :"
        puts "#{registration.first_name} #{registration.last_name}" 
        logger.info "#{registration.first_name} #{registration.last_name} #{password}"
      else 
        users_not_added << "#{registration.first_name} #{registration.last_name}" 
        puts "user is not added:"
        puts "#{registration.first_name} #{registration.last_name}"
        error_logger.info "#{registration.first_name} #{registration.last_name} #{password}"
      end
    end  
    puts "not added users: "
    puts users_not_added.inspect
    logger.error "not added users: #{users_not_added.inspect}"
  end
end