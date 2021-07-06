class NotificationJobs::SendAddUserToGroupJob
  include SuckerPunch::Job
  include Rails.application.routes.url_helpers

  def perform(user_ids, group, current_user)
    ActiveRecord::Base.connection_pool.with_connection do
      user_ids.each do |u_id|
        user = User.find(u_id)
        if user.firebase_id.present?
          Push::Sender.new([user],
                           I18n.t('notifications.added_to_group.title'),
                           I18n.t('notifications.added_to_group.message',
                                   tutor_name: current_user.full_name,
                                   group_name: group.name),
                           root_url,
                           "addToGroup#{group.id}")
                      .perform
        else
          UserMailer.add_user_to_group_email(user, group, current_user).deliver_now
        end
        Notification::Creator.new(user: user,
                                  originator: current_user,
                                  topic: Notification.topics[:added_to_group],
                                  source: group)
                             .perform
      end
    end
  end
end
