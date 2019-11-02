set :stage, :staging
set :branch, "lessons"#"staging"
set :rails_env, "staging"

role :app, %w{176.58.120.128}
role :web, %w{176.58.120.128}
role :db,  %w{176.58.120.128}

server '176.58.120.128', user: 'root', roles: %w{web app db}
