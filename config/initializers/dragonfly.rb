Dragonfly.app.configure do
  secret ENV["DRAGONFLY_SECRET"] # used to generate the protective SHA
end
