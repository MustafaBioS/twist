require "omniauth-oauth2"

module OmniAuth
  module Strategies
    class HackClub < OmniAuth::Strategies::OAuth2
      option :name, "hack_club"

      option :client_options,
             site: "https://auth.hackclub.com",
             authorize_url: "/oauth/authorize",
             token_url: "/oauth/token",
             auth_scheme: :request_body

      uid { raw_info.dig("identity", "id") }

      info do
        i = raw_info["identity"] || {}
        {
          email: i["primary_email"],
          first_name: i["first_name"],
          last_name: i["last_name"],
          slack_id: i["slack_id"],
          verification_status: i["verification_status"]
        }
      end

      extra { { raw_info: raw_info } }

      def raw_info
        @raw_info ||= access_token.get("/api/v1/me").parsed
      end

      def callback_url
        full_host + callback_path
      end
    end
  end
end