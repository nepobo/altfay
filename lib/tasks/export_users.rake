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
      source_dir_page = "./public/uploads/personal_page/user_avatar/#{user_id}"
      source_dir_user = "./public/uploads/user/avatar/#{user_id}"

      [source_dir_page, source_dir_user].each do |source_dir|
        target_dir = source_dir.gsub("./public/uploads", export_dir)
        FileUtils.mkdir_p(target_dir)
        Dir.glob("#{source_dir}/*").reject { |file| File.basename(file).start_with?("thumb_") }.each do |file|
          FileUtils.cp(file, target_dir)
        end
      end
    end
    puts "Exported #{users.count} users to users_export.json"
  end
end
