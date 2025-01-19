namespace :users do
  desc "Export users to JSON file"
  task export: :environment do
    users = User.select(
      "uid, username", "email, password_digest, accepted_terms, created_at, updated_at,
      email_verified, language, reset_digest, reset_sent_at, activation_digest,
      activated_at, phone, phone_verified, avatar, first_name,
      last_name, phone_e164, time_zone, online, remember_token,
      notifications_config, firebase_id, app_registered_at"
    ).first(3).map(&:attributes)

    File.open("users_export.json", "w") do |f|
      f.write(users.to_json)
    end
    puts "Exported #{users.count} users to users_export.json"
  end
end
