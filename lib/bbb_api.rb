# frozen_string_literal: true

module BbbApi
  RETURNCODE_SUCCESS = "SUCCESS"

  def bbb_endpoint
    Rails.configuration.bigbluebutton_endpoint
  end

  def bbb_secret
    Rails.configuration.bigbluebutton_secret
  end
  
  def bbb_school_endpoint
    Rails.configuration.bigbluebutton_school_endpoint
  end

  def bbb_school_secret
    Rails.configuration.bigbluebutton_school_secret
  end

  # Sets a BigBlueButtonApi object for interacting with the API.
  def bbb
    #bbb_user = if instance_of? Meeting
    #  owner
    #elsif instance_of? User
    #  self
    #end
    #if bbb_user && bbb_user.company&.school?
    #  BigBlueButton::BigBlueButtonApi.new(remove_slash(bbb_school_endpoint), bbb_school_secret, "2.0")
    #else
    #  BigBlueButton::BigBlueButtonApi.new(remove_slash(bbb_endpoint), bbb_secret, "0.8")
    #end
    BigBlueButton::BigBlueButtonApi.new(remove_slash(bbb_endpoint), bbb_secret, "0.8")    
  end

  # Removes trailing forward slash from a URL.
  def remove_slash(s)
    s.nil? ? nil : s.chomp("/")
  end
end
