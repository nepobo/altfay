Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins /^(.*\.|)tutorstudio\.local:3000$/,
            /^(.*\.|)tutorstudio\.storage$/,
            /^(.*\.|)tutorstudio\.ru$/
    resource '*', headers: :any, methods: [:get, :post, :patch, :put]
  end
end
