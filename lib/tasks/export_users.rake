namespace :users do
  desc "Export users to JSON file"
  task export: :environment do
    FileUtils.mkdir_p("./tmp/users_export")
    FileUtils.mkdir_p("./tmp/users_export/avatars")
    users = User.select(
      "id, uid, username", "email, password_digest, accepted_terms, created_at, updated_at,
      email_verified, language, reset_digest, reset_sent_at, activation_digest,
      activated_at, phone, phone_verified, avatar, first_name,
      last_name, phone_e164, time_zone, online, remember_token,
      notifications_config, firebase_id, app_registered_at"
    ).first(3).map(&:attributes)

    File.open("./tmp/users_export/users_export.json", "w") do |f|
      f.write(users.to_json)
    end

    users.each do |user|
      user_id = user["id"]
      source_dir = "./public/uploads/personal_page/user_avatar/#{user_id}"
      target_dir = "./tmp/users_export/avatars/#{user_id}"

      FileUtils.mkdir_p(target_dir)
      Dir.glob("#{source_dir}/*").each do |file|
        FileUtils.cp(file, target_dir)
      end
    end
    puts "Exported #{users.count} users to users_export.json"
  end
end
