# frozen_string_literal: true

require 'test_plugin_helper'

class OmahaSmartProxiesControllerTest < ActionController::TestCase
  test '#status' do
    proxy = FactoryBot.create(:smart_proxy, :omaha)
    details = {
      'sync' => { 'last_sync_time' => '2026-09-26T10:00:00Z' },
      'tracks' => [{ 'name' => 'stable', 'architectures' => ['amd64-usr'] }]
    }
    ForemanOmaha::ProxyStatus::Omaha.any_instance.expects(:details).returns(details)

    get :status, :params => { :id => proxy.id }, :session => set_session_user, :xhr => true

    assert_response :success
    assert_template 'omaha_smart_proxies/_status'
    assert_includes @response.body, 'Last successful sync'
    assert_includes @response.body, 'stable: amd64-usr'
  end
end
