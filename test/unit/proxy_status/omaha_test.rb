# frozen_string_literal: true

require 'test_plugin_helper'

module ForemanOmaha
  module ProxyStatus
    class OmahaTest < ActiveSupport::TestCase
      test 'fetches and caches Omaha details' do
        proxy = FactoryBot.create(:smart_proxy, :omaha)
        sync_status = { 'last_sync_time' => '2026-09-26T10:00:00Z' }
        tracks = [{ 'name' => 'stable', 'architectures' => ['amd64-usr'] }]

        ProxyAPI::Omaha.any_instance.expects(:sync_status).once.returns(sync_status)
        ProxyAPI::Omaha.any_instance.expects(:tracks).once.returns(tracks)

        status = proxy.statuses.fetch(:omaha)
        assert_instance_of ForemanOmaha::ProxyStatus::Omaha, status

        expected = { 'sync' => sync_status, 'tracks' => tracks }
        assert_equal expected, status.details
        assert_equal expected, status.details
      end

      test 'normalizes invalid proxy responses' do
        proxy = FactoryBot.create(:smart_proxy, :omaha)
        ProxyAPI::Omaha.any_instance.expects(:sync_status).returns(false)
        ProxyAPI::Omaha.any_instance.expects(:tracks).returns(true)

        assert_equal({ 'sync' => {}, 'tracks' => [] }, proxy.statuses.fetch(:omaha).details)
      end
    end
  end
end
