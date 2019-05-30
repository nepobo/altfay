# frozen_string_literal: true

class Dashboard::ErrorsController < DashboardController
  def not_found
    render status: 404, formats: :html
  end

  def unprocessable
    render status: 422, formats: :html
  end

  def internal_error
    render status: 500, formats: :html
  end
end
