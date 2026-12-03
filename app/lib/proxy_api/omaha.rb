# frozen_string_literal: true

module ProxyAPI
  class Omaha < ProxyAPI::Resource
    def initialize(args)
      @url = "#{args[:url]}/omaha"
      super args
    end

    def sync_status
      parse(get('sync'))
    rescue StandardError => e
      raise ProxyException.new(url, e, N_('Unable to fetch the Omaha sync status'))
    end

    def tracks
      parse(get('tracks'))
    rescue StandardError => e
      raise ProxyException.new(url, e, N_('Unable to fetch the Omaha release channels'))
    end
  end
end
