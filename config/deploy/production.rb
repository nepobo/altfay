set :stage, :production
set :branch, "master"
set :rails_env, "production"

role :app, %w{176.58.122.182}
role :web, %w{176.58.122.182}
role :db,  %w{176.58.122.182}

server '176.58.122.182', user: 'root', roles: %w{web app db}
