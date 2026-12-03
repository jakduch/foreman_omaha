# frozen_string_literal: true

module ForemanOmaha
  module ApplicationHelper
    def facets_count(association, resource_name = controller.resource_name)
      @facets_count ||= Host::Managed.reorder('').authorized.joins(association).group("#{resource_name}_id").count
    end

    def format_omaha_sync_time(value)
      return _('Never') if value.blank?

      date_time_absolute(Time.zone.parse(value))
    rescue ArgumentError, TypeError
      value
    end
  end
end
