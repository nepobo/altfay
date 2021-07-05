class Notification::SendAddUserToGroupJob
  include SuckerPunch::Job
  include Rails.application.routes.url_helpers

  def perform(user_ids, group, current_user)
    user_ids.each do |u_id|
      user = User.find(u_id)
      if user.firebase_id != nil
        Push::Sender.new([user],
                              I18n.t('notifications.added_to_group.title', tutor_name: current_user.full_name),
                              I18n.t('notifications.added_to_group.message',tutor_name: current_user.full_name, group_name: group.name),
                              root_url,
                              "addToGroup#{group.id}")
                            .perform
      else
        UserMailer.add_user_to_group_email(user, group, current_user).deliver_now
      end
      Notification::Creator.new(user: user,
                                      originator: current_user,
                                      topic: Notification.topics[:added_to_group],
                                      source: current_user)
                                 .perform
    end
  end

end
