source "https://rubygems.org"

# Specify your gem's dependencies in assembling_machine.gemspec.
gemspec

gem "puma"

gem "sqlite3"

# Hard dependency for Rails task
gem "propshaft"

# Fetch and parse RSS Feed
gem "faraday"

# Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
gem "rubocop-rails-omakase", require: false

# Start debugger with binding.b [https://github.com/ruby/debug]
# gem "debug", ">= 1.0.0"

group :development do
  gem "dotenv-rails", require: "dotenv/load"
end
