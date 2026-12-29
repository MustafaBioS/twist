require "omniauth/strategies/hack_club"

Rails.application.config.middleware.use OmniAuth::Builder do
  provider :hack_club,
           ENV.fetch("HACK_CLUB_CLIENT_ID"),
           ENV.fetch("HACK_CLUB_CLIENT_SECRET"),
           scope: "openid email name profile verification_status slack_id"
end