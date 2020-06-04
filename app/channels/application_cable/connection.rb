# frozen_string_literal: true

module ApplicationCable
  class Connection < ActionCable::Connection::Base
    identified_by :current_user

    def connect
      user = User.find_by(id: cookies.encrypted['_altfay_session']['user_id'])

      #reject_unauthorized_connection unless user

      self.current_user = user
    end
  end
end
