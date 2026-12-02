# frozen_string_literal: true

Rollbar.configure do |config|
  config.access_token = ApplicationSecrets.rollbar_access_token
  config.enabled = config.access_token.present? && !Rails.env.local?
  config.environment = Rails.env
end
