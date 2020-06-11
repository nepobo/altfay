# frozen_string_literal: true

# Be sure to restart your server when you modify this file.

# Version of your assets, change this if you want to expire all your assets.
Rails.application.config.assets.version = '1.0'

# Add additional assets to the asset load path
# Rails.application.config.assets.paths << Emoji.images_path

# Precompile additional assets.
# application.js, application.css, and all non-JS/CSS in app/assets folder are already added.
#Rails.application.config.assets.precompile += %w()
Rails.application.config.assets.precompile += %w( dashboard.scss 
                                                  frontend.scss )                                      
Rails.application.config.assets.precompile += %w( dashboard.js
                                                  dashboard_modal.js  
                                                  frontend.js )
Rails.application.config.assets.precompile += %w( ckeditor/config.js )
Rails.application.config.assets.precompile += %w( zadarma/style.css )
Rails.application.config.assets.precompile += %w( zadarma/detectWebRTC.min.js )
Rails.application.config.assets.precompile += %w( zadarma/jssip.min.js )
Rails.application.config.assets.precompile += %w( zadarma/widget.min.js )
Rails.application.config.assets.precompile += %w( libphonenumber/utils.js )
Rails.application.config.assets.precompile << /\.(?:svg|eot|woff|ttf)\z/
Rails.application.config.assets.precompile += %w( dashforge/calendar-events.js 
                                                  dashforge/dashforge.calendar.js 
                                                  dashforge/dashforge.chat.js 
                                                  dashforge/dashforge.contacts.js
                                                  dashforge/calendar-events.js
                                                  dashforge/dashforge.filemgr.js )
Rails.application.config.assets.precompile += %w( dashforge_utils/dashforge.calendar.css 
                                                  dashforge_utils/dashforge.chat.css 
                                                  dashforge_utils/dashforge.contacts.css
                                                  dashforge_utils/dashforge.filemgr.css
                                                  libs/fullcalendar.min.css )                                            
                                                