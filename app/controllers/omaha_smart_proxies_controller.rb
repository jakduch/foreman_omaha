# frozen_string_literal: true

class OmahaSmartProxiesController < ApplicationController
  before_action :find_resource

  def status
    omaha_status = @smart_proxy.statuses[:omaha]
    raise ::Foreman::Exception, N_('No Omaha feature found on this Smart Proxy') unless omaha_status

    render :partial => 'omaha_smart_proxies/status',
           :locals => { :details => omaha_status.details }
  rescue Foreman::Exception => e
    process_ajax_error e
  end

  def resource_class
    ::SmartProxy
  end

  private

  def action_permission
    :view
  end

  def resource_name(resource = controller_name)
    resource = 'smart_proxies' if resource == 'omaha_smart_proxies'
    super(resource)
  end
end
