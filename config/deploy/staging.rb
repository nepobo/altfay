set :stage, :staging
set :branch, "confirm_avatar_upload"
set :rails_env, "staging"

role :app, %w{altfay.online}
role :web, %w{altfay.online}
role :db,  %w{altfay.online}

set :deploy_to, "/opt/rails/fay-beta"
set :puma_bind, "unix://#{shared_path}/tmp/sockets/fay-beta-puma.sock"
set :puma_state, "#{shared_path}/tmp/pids/puma-beta.state"
set :puma_pid, "#{shared_path}/tmp/pids/puma-beta.pid"

server 'altfay.online', user: 'ivan', roles: %w{web app db}

Rake::Task["whenever:update_crontab"].clear_actions
Rake::Task["rpush:restart"].clear_actions
