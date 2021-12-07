set :stage, :staging
set :branch, "changeviews"
set :rails_env, "staging"

role :app, %w{185.26.30.105}
role :web, %w{185.26.30.105}
role :db,  %w{185.26.30.105}

set :deploy_to, "/opt/rails/tutor-beta"
set :puma_bind, "unix://#{shared_path}/tmp/sockets/tutor-beta-puma.sock"
set :puma_state, "#{shared_path}/tmp/pids/puma-beta.state"
set :puma_pid, "#{shared_path}/tmp/pids/puma-beta.pid"

server '185.26.30.105', user: 'godfather', roles: %w{web app db}

Rake::Task["whenever:update_crontab"].clear_actions
Rake::Task["rpush:restart"].clear_actions
