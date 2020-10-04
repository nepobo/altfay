# frozen_string_literal: true

# Be sure to restart your server when you modify this file.

Rails.application.config.session_store :cookie_store, key: '_altfay_session',
                                       domain: ".#{app_config.host}",#:all, 
                                       tld_length: 2 
                                       #, secure: true
