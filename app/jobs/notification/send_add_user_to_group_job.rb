class Notification::SendAddUserToGroupJob
  include SuckerPunch::Job

  def perform(user_ids, group, current_user)
    user_ids.each do |u_id|
      user = User.find(u_id)
      UserMailer.add_user_to_group_email(user, group, current_user).deliver_now
    end
  end

end
