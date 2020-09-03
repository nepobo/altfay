# frozen_string_literal: true

source 'https://rubygems.org'

git_source(:github) do |repo_name|
  repo_name = "#{repo_name}/#{repo_name}" unless repo_name.include?("/")
  "https://github.com/#{repo_name}.git"
end

# Bundle edge Rails instead: gem 'rails', github: 'rails/rails'
gem 'rails', '~> 5.1.6'

# Use Puma as the app server
gem 'puma', '~> 3.7'

# Use SQLite as the primary database.
group :development, :test do
  gem 'pg', '~> 0.18'
end

# Use SCSS for stylesheets
gem 'sass-rails', '~> 5.0'

# Use Uglifier as compressor for JavaScript assets
gem 'uglifier', '>= 1.3.0'

# Use CoffeeScript for .coffee assets and views
gem 'coffee-rails', '~> 4.2'

# See https://github.com/rails/execjs#readme for more supported runtimes
gem 'mini_racer', platforms: :ruby

# Use jquery as the JavaScript library
gem 'jquery-rails'
gem 'jquery-ui-rails'

# Turbolinks makes navigating your web application faster. Read more: https://github.com/turbolinks/turbolinks
gem 'turbolinks', '~> 5'

# Webpacker makes it easy to use the JavaScript pre-processor and bundler webpack 4.x.x+
# to manage application-like JavaScript in Rails.
gem 'webpacker', '~> 4.x'
gem 'js-routes'

# Build JSON APIs with ease. Read more: https://github.com/rails/jbuilder
gem 'jbuilder', '~> 2.5'

# Use Redis adapter to run Action Cable in production
gem 'redis', '~> 4.0'

# Use ActiveModel has_secure_password
gem 'bcrypt', '~> 3.1.7'

gem 'active_link_to'

gem 'active_model_serializers'

# Authentication.
gem 'omniauth'
gem 'omniauth-twitter'
gem 'omniauth-google-oauth2'
gem 'omniauth-microsoft-office365', '~> 0.0.7'
gem 'omniauth-ldap'
gem 'omniauth-bn-launcher', '~> 0.1.0'

# BigBlueButton API wrapper.
gem 'bigbluebutton-api-ruby'

# Front-end.
gem 'bootstrap', '~> 4.3.1'
gem 'tabler-rubygem'
gem "simple_calendar", "~> 2.0"
#gem 'bootstrap-sass', '3.3.7'
gem 'sassc-rails', '>= 2.1.0'
gem 'font-awesome-rails'
gem 'ckeditor', github: 'galetahub/ckeditor'
gem 'bootstrap4-datetime-picker-rails'
gem 'recurring_select'
gem 'loaf'
gem 'filesize', '~> 0.2.0'
gem 'responders'

gem 'browser-timezone-rails'

#files upload
gem 'carrierwave'
gem 'mini_magick'
gem 'file_validators'

#globalization
gem 'friendly_id', '~> 5.2.4'
gem 'globalize', '~> 5.1.0'
gem 'friendly_id-globalize'
gem 'activeadmin-globalize', git: 'https://github.com/macrocoders/activeadmin-globalize', branch: 'develop' 
gem 'babosa'
gem 'translit'

# For detecting the users preferred language.
gem 'http_accept_language'

# Markdown parsing.
gem 'redcarpet'

# For health check endpoint
gem "health_check"

#superadmin dashboard
gem 'activeadmin'

#exceptions observation
gem 'rollbar'

gem 'browser'

gem "letter_opener"

#working with excel 
gem "axlsx"
gem 'caxlsx_rails'

#background jobs
gem 'sucker_punch'

group :production do
  # Use a postgres database in production.
  gem 'pg', '~> 0.18'
end

group :development, :test do
  # Call 'byebug' anywhere in the code to stop execution and get a debugger console
  gem 'byebug', platform: :mri
  # Adds support for Capybara system testing and selenium driver
  gem 'capybara', '~> 2.13'
  gem 'selenium-webdriver'
end
# Environment configuration.
gem 'dotenv-rails'

#Role management library
gem 'rolify'

#phone validation
gem 'phonelib'

#authorization
gem "pundit"

#gem 'shrine', '~> 2.9'
#gem 'shrine-tus', '~> 1.2'

group :test do
  # Include Rspec and other testing utilities.
  gem 'rspec-rails', '~> 3.7'
  gem 'action-cable-testing'
  gem 'rails-controller-testing'
  gem 'shoulda-matchers', '~> 3.1'
  gem 'webmock'
  # Ruby linting.
  gem 'rubocop'
end

group :development do
  # Access an IRB console on exception pages or by using <%= console %> anywhere in the code.
  gem 'web-console', '>= 3.3.0'
  gem 'listen', '>= 3.0.5', '< 3.2'
  gem "better_errors"
  gem "binding_of_caller"
  # Spring speeds up development by keeping your application running in the background. Read more: https://github.com/rails/spring
  gem 'spring'
  gem 'foreman'
  gem 'spring-watcher-listen', '~> 2.0.0'
  gem 'capistrano', "~> 3.11", require: false
  gem 'capistrano-rails', require: false
  gem 'capistrano-rbenv', require: false
  gem 'capistrano-bundler', require: false
  gem 'capistrano3-puma',   require: false
  gem 'capistrano-yarn', require: false
  gem 'capistrano-nvm', require: false
end

group :development, :test do
  gem 'faker'
  gem 'factory_bot_rails'
  gem 'pry-rails'
end

gem 'remote_syslog_logger'

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: [:mingw, :mswin, :x64_mingw, :jruby]

gem 'coveralls', require: false

gem 'random_password'

gem 'ancestry'

gem 'filters_spam', '~> 0.4'

#localisation
#gem 'i18n-timezones'

# Refinery CMS
gem 'refinerycms', '~> 4.0'
# Optionally, specify additional Refinery CMS Extensions here:
gem 'refinerycms-acts-as-indexed', ['~> 3.0', '>= 3.0.0']
gem 'refinerycms-wymeditor', ['~> 2.0', '>= 2.0.0'], 
                             git: 'https://github.com/macrocoders/refinerycms-wymeditor',
                             branch: 'master' 
gem 'refinerycms-authentication-devise', '~> 2.0'
gem 'refinerycms-blog', git: 'https://github.com/refinery/refinerycms-blog', branch: 'master'
gem 'refinerycms-inquiries', git: 'https://github.com/refinery/refinerycms-inquiries', branch: 'master'
gem 'refinerycms-page-images', '~> 4.0.0', git: 'https://github.com/refinery/refinerycms-page-images', branch: 'master'
gem 'refinerycms-image_slideshows', git: 'git@github.com:ivanfefilov/refinerycms-image-slideshows.git', branch: 'master'
