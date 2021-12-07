require_relative 'boot'

require 'rails/all'
# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Fay
  class Application < Rails::Application
    # Settings in config/environments/* take precedence over those specified here.
    # Application configuration should go into files in config/initializers
    # -- all .rb files in that directory are automatically loaded.
    config.load_defaults 6.0

    # Use custom error routes.
    config.exceptions_app = routes

    config.i18n.load_path += Dir[Rails.root.join('config', 'locales', '**', '*.{rb,yml}')]

    config.i18n.available_locales = [:ru, :en]
    config.i18n.default_locale = :ru

    config.i18n.available_locales.each do |locale|
      config.i18n.fallbacks[locale] = [locale, :ru]
    end
        
    config.to_prepare do
      ActionView::Base.field_error_proc = proc do |html_tag|
        html_tag.html_safe
      end
    end
    
    config.active_job.queue_adapter = :sucker_punch

    # Use standalone BigBlueButton server.
    config.bigbluebutton_endpoint = ENV["BIGBLUEBUTTON_ENDPOINT"]
    config.bigbluebutton_secret = ENV["BIGBLUEBUTTON_SECRET"]

    # Fix endpoint format if required.
    config.bigbluebutton_endpoint += 
      "/" unless config.bigbluebutton_endpoint.ends_with?('/')
    config.bigbluebutton_endpoint += 
      "api/" if config.bigbluebutton_endpoint.ends_with?('bigbluebutton/')
    config.bigbluebutton_endpoint +=
      "bigbluebutton/api/" unless config.bigbluebutton_endpoint
                                        .ends_with?('bigbluebutton/api/')
    
    # Specify the email address that all mail is sent from
    config.smtp_sender = ENV['SMTP_SENDER'] || "noreply@altfay.com"

    # Determine if app should enable email verification
    config.enable_email_verification = (ENV['ALLOW_MAIL_NOTIFICATIONS'] == "true")

    config.enable_sms_verification = (ENV['ALLOW_SMS_NOTIFICATIONS'] == "true")

    # The maximum number of rooms included in one bbbapi call
    config.pagination_number = ENV['PAGINATION_NUMBER'].to_i == 0 ? 
                               25 : 
                               ENV['PAGINATION_NUMBER'].to_i

    config.assets.paths << Rails.root.join("app", "assets", "fonts")

    config.generators do |g|
      g.test_framework :rspec,
        fixtures: true,
        view_specs: false,
        helper_specs: false,
        routing_specs: false,
        controller_specs: false,
        request_specs: true

      g.fixture_replacement :factory_bot, dir: 'spec/factories/'
    end
    
    #prevent turbo being precompiled by sprockets because webpack is doing that
    config.after_initialize do
      config.assets.precompile.delete('turbo')
    end
    
    config.bank_aid = '443222'
  end
end
