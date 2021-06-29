class Notification::SendAddUserToGroupJob
  include SuckerPunch::Job

  def perform(user_ids, group)
    logger.info(user_ids)
    user_ids.each do |u_id|
      user = User.find(u_id)
      UserMailer.add_user_to_group_email(user,group).deliver_now
    end
  end

end
