# frozen_string_literal: true

source 'https://rubygems.org'

gem 'activerecord'
gem 'aws-sdk-sqs'
gem 'benchmark'
gem 'dynamoid'
gem 'amazing_print'
gem 'discordrb'
gem 'httparty'
kybus_local = File.expand_path('vendor/kybus', __dir__)
if Dir.exist?(kybus_local)
  kybus_bot_options = { path: File.join(kybus_local, 'kybus-bot') }
  kybus_storage_options = { path: File.join(kybus_local, 'kybus-storage') }
else
  kybus_repo = ENV.fetch('KYBUS_BOT_REPO', 'https://github.com/TachoMex/kybus.git')
  kybus_ref = ENV['KYBUS_BOT_REF']
  kybus_bot_options = { git: kybus_repo, glob: 'kybus-bot/*.gemspec', branch: 'master' }
  kybus_storage_options = { git: kybus_repo, glob: 'kybus-storage/*.gemspec', branch: 'master' }
  if kybus_ref && !kybus_ref.empty?
    kybus_bot_options[:ref] = kybus_ref
    kybus_storage_options[:ref] = kybus_ref
  end
end

gem 'kybus-bot', **kybus_bot_options
gem 'kybus-client'
gem 'kybus-configs'
gem 'kybus-core'
gem 'kybus-logger'
gem 'kybus-nanoservice'
gem 'kybus-storage', **kybus_storage_options
gem 'nokogiri'
gem 'pg'
gem 'pry'
gem 'rake'
gem 'sequel'
gem 'sidekiq'
gem 'telegram-bot-ruby'

group :development do
  gem 'sqlite3', '~> 1.4'
  gem 'awesome_print'
  gem 'byebug'
  gem 'mocha'
  gem 'rack'
  gem 'rack-minitest'
  gem 'simplecov'
  gem 'webmock'
end
