class Companies::ReportsController < ApplicationController
  before_action :find_company
  before_action :init_base_meetings_scope

  respond_to :html, :xlsx

  def index
  end

  def create
    @date_from = Date.civil(params["date_from"]["(1i)"].to_i,
                            params["date_from"]["(2i)"].to_i,
                           params["date_from"]["(3i)"].to_i)
    @date_to = Date.civil(params["date_to"]["(1i)"].to_i,
                          params["date_to"]["(2i)"].to_i,
                          params["date_to"]["(3i)"].to_i) + 1.day

    @meetings = @base_meetings_scope.flat_map do |m|
      m.calendar_events(@date_from, @date_to)
    end

    @meetings = @meetings.select do |m|
      m.start_time &&
      m.start_time >= @date_from &&
      m.start_time <= @date_to
    end.sort_by { |m| m.start_time }
  end

  def export
    @date_from = Date.parse(params[:date_from])
    @date_to = Date.parse(params[:date_to]) + 1.day

    @report_name = @tutor.present? ? @tutor.last_name : @company.name

    @meetings = @base_meetings_scope.flat_map do |m|
      m.calendar_events(@date_from, @date_to)
    end

    @meetings = @meetings.select do |m|
      m.start_time &&
      m.start_time >= @date_from &&
      m.start_time <= @date_to
    end.sort_by { |m| m.start_time }

    respond_to do |format|
      format.xlsx {
        response.headers[
          'Content-Disposition'
        ] = "attachment; filename=#{@report_name}_#{[@date_from, @date_to].join('-')}.xlsx"
      }
      format.html { redirect_to company_reports_path(@company) }
    end
  end

  private

    def init_base_meetings_scope
      @base_meetings_scope = current_user
                             .company_meetings
                             .includes(sessions: [:attendees, :recordings])

      if params[:tutor_id].present?
        @base_meetings_scope = @base_meetings_scope.owned_by([params[:tutor_id]])
      end
    end

    def find_company
      @company = Company.find_by_id params[:company_id]
      authorize @company, :manage?
    end
end
