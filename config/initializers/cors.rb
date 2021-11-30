Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins /^(.*\.|)tutorstudio\.local:3000$/,
            /^(.*\.|)tutorstudio\.online$/,
            /^(.*\.|)tutorstudio\.com$/
    resource '*', headers: :any, methods: [:get, :post, :patch, :put]
  end
end
