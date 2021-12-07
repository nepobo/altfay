set :stage, :production
set :branch, "master"
set :rails_env, "production"

role :app, %w{185.26.30.105}
role :web, %w{185.26.30.105}
role :db,  %w{185.26.30.105}

set :deploy_to, "/opt/rails/tutor"
set :puma_bind, "unix://#{shared_path}/tmp/sockets/tutor-puma.sock"
set :puma_state, "#{shared_path}/tmp/pids/puma.state"
set :puma_pid, "#{shared_path}/tmp/pids/puma.pid"

server '185.26.30.105', user: 'godfather', roles: %w{web app db}
