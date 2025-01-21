namespace :users do
  desc "Export users to JSON file"
  task export: :environment do
    export_dir = File.expand_path("~/temp/users_export")
    puts FileUtils.mkdir_p(export_dir)
    users = User.with_role(:tutor).select(
      "users.id AS user_id, uid, username, email, password_digest, accepted_terms,
      email_verified, language, reset_digest, reset_sent_at, activation_digest,
      activated_at, phone, phone_verified, avatar, first_name,
      last_name, phone_e164, time_zone, online, remember_token,
      notifications_config, firebase_id, app_registered_at"
    ).first(3).map(&:attributes)

    File.open("#{export_dir}/users_export.json", "w") do |f|
      f.write(users.to_json)
    end

    users.each do |user|
      user_id = user["user_id"]
      page_id = User.find(user_id).page&.id
      if page_id
        source_dir_page = "./public/uploads/personal_page/user_avatar/#{page_id}"
        target_dir_page = "#{export_dir}/personal_page/user_avatar/#{page_id}"
        FileUtils.mkdir_p(target_dir_page)
        Dir.glob("#{source_dir_page}/*").reject { |file| File.basename(file).start_with?("thumb_") }.each do |file|
          FileUtils.cp(file, target_dir_page)
        end
      end

      source_dir_user = "./public/uploads/user/avatar/#{user_id}"
      target_dir_user = "#{export_dir}/user/avatar/#{user_id}"

      FileUtils.mkdir_p(target_dir_user)
      Dir.glob("#{source_dir_user}/*").reject { |file| File.basename(file).start_with?("thumb_") }.each do |file|
        FileUtils.cp(file, target_dir_user)
      end
    end
    puts "Exported #{users.count} users to users_export.json"
  end
end
