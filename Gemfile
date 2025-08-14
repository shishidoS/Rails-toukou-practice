source "https://rubygems.org"

# Railsのバージョンをそのまま
gem "rails", "8.0.2.1"

# propshaftのバージョンを6.1.xに合わせる


# sqlite3のバージョンをそのまま
gem "sqlite3", ">= 2.1"

# Pumaのバージョンもそのまま
gem "puma", ">= 5.0"

# importmap-railsとその他のライブラリもそのまま
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"

# Active Model has_secure_password
# gem "bcrypt", "~> 3.1.7"

gem "tzinfo-data", platforms: %i[windows jruby]


# bootsnapをそのまま使用
gem "bootsnap", require: false

# thrusterもそのまま
gem "thruster", require: false

# image_processingを無効化
# gem "image_processing", "~> 1.2"

group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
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
