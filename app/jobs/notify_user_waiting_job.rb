class NotifyUserWaitingJob < ApplicationJob
  queue_as :default

  def perform(meeting)
    meeting.notify_waiting
  end
end
