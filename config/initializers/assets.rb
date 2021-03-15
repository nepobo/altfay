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
Rails.application.config.assets.precompile += %w( dashforge/dashforge.chat.js )
Rails.application.config.assets.precompile += %w( dashforge/dashforge.calendar.css 
                                                  dashforge/dashforge.chat.css 
                                                  dashforge/dashforge.contacts.css
                                                  dashforge/dashforge.filemgr.css
                                                  dashforge/dashforge.profile.css
                                                  libs/fullcalendar.min.css
                                                  viewer.css )                                            
Rails.application.config.assets.precompile += %w( wymeditor/lang/ru.js )
Rails.application.config.assets.precompile += %w( wymeditor/lang/en.js )
Rails.application.config.assets.precompile += %w( jquery-ui/widgets/sortable.js )
Rails.application.config.assets.precompile += %w( dashboard_custom/sort.js )
Rails.application.config.assets.precompile += %w( viewer/viewer.min.js )
Rails.application.config.assets.precompile += %w( viewer/jquery-viewer.min.js )
Rails.application.config.assets.precompile += %w( videojs/video.min.js
                                                  videojs/videojs-quality-selector.min.js
                                                  videojs/videojs-quality-selector.css)
