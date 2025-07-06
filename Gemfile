# Gemfile

source "https://rubygems.org"

# Rails
gem "rails", "~> 8.0.2"

# Asset-Pipeline
gem "propshaft"

# Datenbank
gem "sqlite3", ">= 2.1"

# Webserver
gem "puma", ">= 5.0"

# JavaScript & Hotwire
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"

# JSON-APIs
gem "jbuilder"

# Authentifizierung
gem "bcrypt", "~> 3.1.7"
gem "devise"

# Zeit-Handling
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Rails-internes Caching/Queue/Action Cable
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Bootzeit-Optimierung
gem "bootsnap", require: false

# Docker-Deployment
gem "kamal", require: false

# HTTP-Caching
gem "thruster", require: false

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end
