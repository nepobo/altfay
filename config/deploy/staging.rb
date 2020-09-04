set :stage, :staging
set :branch, "master"
set :rails_env, "staging"

role :app, %w{185.26.29.22}
role :web, %w{185.26.29.22}
role :db,  %w{185.26.29.22}

set :deploy_to, "/opt/rails/fay-beta"
set :puma_bind, "unix://#{shared_path}/tmp/sockets/fay-beta-puma.sock"
set :puma_state,      "#{shared_path}/tmp/pids/puma-beta.state"
set :puma_pid,        "#{shared_path}/tmp/pids/puma-beta.pid"

server '185.26.29.22', user: 'ivan', roles: %w{web app db}
