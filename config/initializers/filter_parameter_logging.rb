# Be sure to restart your server when you modify this file.

# Configure sensitive parameters which will be filtered from the log file.
# These also apply to bind values in SQL logs: `:token` keeps bearer tokens looked
# up in `oauth_access_tokens` out of the logs.
Rails.application.config.filter_parameters += [:password, :token, :secret, :email, :username]
