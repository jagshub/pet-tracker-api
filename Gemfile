# frozen_string_literal: true

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.3.4'

# Bult-in gems
gem 'rails', '~> 7.1.0'
gem 'sqlite3'

# Use Puma as the app server
gem 'puma', '~> 6.0'

# Use Rack CORS for handling Cross-Origin Resource Sharing
gem 'rack-cors'

# Use dotenv-rails for managing environment variables
gem 'dotenv-rails'

# API-specific gems
gem 'active_model_serializers', '~> 0.10.2'
gem 'pagy', '~> 6.0'

# Fix for uninitialized constant ActiveSupport::LoggerThreadSafeLevel::Logger (NameError)
gem 'concurrent-ruby', '1.3.4'

# Testing and development gems
group :development, :test do
  # Speed up boot process with bootsnap
  gem 'bootsnap', require: false
  gem 'factory_bot_rails', '~> 6.0'
  gem 'rspec-rails', '~> 6.0'
  gem 'rubocop', '~> 1.50'
  gem 'rubocop-performance'
  gem 'rubocop-rails'
  gem 'rubocop-rspec'
  gem 'faker', '~> 2.0'
end

# Testing gems
group :test do
  gem 'simplecov', require: false
end
