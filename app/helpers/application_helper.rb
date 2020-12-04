# frozen_string_literal: true

require 'bbb_api'

module ApplicationHelper
  include MeetingsHelper
  include BbbApi

  # Determine if application is configured to allow user signups.
  def allow_user_signup?
    Rails.configuration.allow_user_signup
  end

  # Determines if the BigBlueButton endpoint is the default.
  def bigbluebutton_endpoint_default?
    Rails.configuration.bigbluebutton_endpoint_default == Rails.configuration.bigbluebutton_endpoint
  end

  # Returns language selection options
  def language_options
    locales = I18n.available_locales
    language_opts = [['<<<< ' + t("language_default") + ' >>>>', "default"]]
    locales.each do |locale|
      language_name = t("language_name", locale: locale)
      language_name = locale.to_s if locale != :en && language_name == 'English'
      language_opts.push([language_name, locale.to_s])
    end
    language_opts.sort
  end

  # Parses markdown for rendering.
  def markdown(text)
    markdown = Redcarpet::Markdown.new(Redcarpet::Render::HTML,
      no_intra_emphasis: true,
      fenced_code_blocks: true,
      disable_indented_code_blocks: true,
      autolink: true,
      tables: true,
      underline: true,
      highlight: true)

    markdown.render(text).html_safe
  end

  # Return all the translations available in the client side through javascript
  def current_translations
    @translations ||= I18n.backend.send(:translations)
    @translations[I18n.locale].with_indifferent_access[:javascript] || {}
  end
  
  def is_home_page(page)
    page && page.link_url == "/"
  end
    
  def get_country_by_phone(phone)
    parsed_phone = Phonelib.parse(phone)
    return nil unless parsed_phone.present?
    parsed_phone.country
  end
  
  def find_page_title(page)
    page.menu_title.present? ? page.menu_title : page.title
  end
  
  def browser_time_zone
    browser_tz = ActiveSupport::TimeZone.find_tzinfo(cookies["browser.timezone"])
    ActiveSupport::TimeZone.all.find { |zone| zone.tzinfo == browser_tz } || Time.zone
  rescue TZInfo::UnknownTimezone, TZInfo::InvalidTimezoneIdentifier
    Time.zone
  end
  
  def company_admin_interface?
    return false unless current_user
    current_user.company_admin? && current_user.interface_admin?
  end
  
  def video_path_for(user:, video:)
    return dashboard_video_path(video) if video.user_id == user.id
    dashboard_pupil_video_path(video)
  end
  
  def button_loader
    "<div class='spinner-border spinner-border-sm' role='status'/>".html_safe
  end  
end
