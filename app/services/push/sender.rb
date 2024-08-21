class Push::Sender
  def initialize(users, title, message, link, tag)
    @users = users
    @title = title
    @message = message
    @link = link
    @tag = tag
  end

  def perform
    android_reg_ids = @users.pluck(:firebase_id).compact
    if android_reg_ids.any?
      Push::ApiSender.new(android_reg_ids,
                          @title,
                          @message,
                          @link,
                          @tag)
        .perform
      # Push::AndroidSender.new(android_reg_ids,
      #                         @title,
      #                         @message,
      #                         @link,
      #                         @tag)
      #                    .perform
    end
  end
end
