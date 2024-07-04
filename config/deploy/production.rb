set :stage, :production
set :branch, "master"
set :rails_env, "production"

role :app, %w{altfay.com}
role :web, %w{altfay.com}
role :db,  %w{altfay.com}

set :deploy_to, "/opt/rails/fay"
set :puma_bind, "unix://#{shared_path}/tmp/sockets/fay-puma.sock"
set :puma_state, "#{shared_path}/tmp/pids/puma.state"
set :puma_pid, "#{shared_path}/tmp/pids/puma.pid"

server 'altfay.com', user: 'ivan', roles: %w{web app db}
