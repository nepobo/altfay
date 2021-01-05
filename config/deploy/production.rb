set :stage, :production
set :branch, "master"
set :rails_env, "production"

role :app, %w{185.26.30.99}
role :web, %w{185.26.30.99}
role :db,  %w{185.26.30.99}

set :deploy_to, "/opt/rails/fay"
set :puma_bind, "unix://#{shared_path}/tmp/sockets/fay-puma.sock"
set :puma_state,      "#{shared_path}/tmp/pids/puma.state"
set :puma_pid,        "#{shared_path}/tmp/pids/puma.pid"

server '185.26.30.99', user: 'ivan', roles: %w{web app db}
