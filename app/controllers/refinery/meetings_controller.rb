class Refinery::MeetingsController < ApplicationController
  http_basic_authenticate_with name: "test", password: "4ltf4y"
  
  def index
    user = User.find_by_id 2 #vetal account
    opts = {
      user_is_moderator: true,
      meeting_logout_url: "https://altfay.com",
      meeting_recorded: true,
      moderator_message: "Test meeting",
      join_via_html5: true  
    }
    room = user.main_room

    begin
      render plain: room.join_path(user.full_name, opts, user.uid)
    rescue BigBlueButton::BigBlueButtonException => exc
      render plain: "unable to start meeting"
    end
  end

end
