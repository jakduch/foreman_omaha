# frozen_string_literal: true

module ForemanOmaha
  module ProxyStatus
    class Omaha < ::ProxyStatus::Base
      def details
        fetch_proxy_data do
          sync_status = api.sync_status
          tracks = api.tracks
          {
            'sync' => sync_status.is_a?(Hash) ? sync_status : {},
            'tracks' => tracks.is_a?(Array) ? tracks.select { |track| track.is_a?(Hash) } : []
          }
        end
      end

      def self.humanized_name
        'Omaha'
      end

      protected

      def api_class
        ProxyAPI::Omaha
      end
    end
  end
end
