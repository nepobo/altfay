# frozen_string_literal: true

module Verifier
  extend ActiveSupport::Concern

  # Returns the link the user needs to click to verify their account
  def user_verification_link
    request.base_url + dashboard_edit_account_activation_path(token: @user.activation_token, email: @user.email)
  end
end
