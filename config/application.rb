require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module RecetasWep
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.0

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # Set default time zone and locale for the application
    config.time_zone = 'UTC'
    config.i18n.default_locale = :es
  config.active_record.default_timezone = :utc

    # Uncomment and use the following to add extra eager load paths if needed
    # config.eager_load_paths << Rails.root.join("extras")
  end
end
