class Companies::ReportsController < ApplicationController
  before_action :find_company

  respond_to :html, :xlsx

  def index
  end

  def create
    @date_from = Date.civil(params["date_from"]["(1i)"].to_i,
                           params["date_from"]["(2i)"].to_i,
                           params["date_from"]["(3i)"].to_i)
    @date_to = Date.civil(params["date_to"]["(1i)"].to_i,
                         params["date_to"]["(2i)"].to_i,
                         params["date_to"]["(3i)"].to_i)

    @meetings = find_meetings(@date_from, @date_to)
  end

  def export
    @date_from = Date.parse(params[:date_from])
    @date_to = Date.parse(params[:date_to])

    @report_name = @tutor.present? ? @tutor.last_name : @company.name

    @meetings = find_meetings(@date_from, @date_to)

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

    def find_meetings(date_from, date_to)
      Meeting.owned_by(tutor_ids)
                   .joins(:sessions)
                   .includes(:sessions)
                   .where("meeting_sessions.created_at >= ? AND
                           meeting_sessions.created_at <= ?",
                          date_from, date_to)
                   .order("meeting_sessions.created_at")
                   .uniq
    end

    def tutor_ids
      if params[:tutor_id].present?
        [params[:tutor_id]]
      else
        @company.tutors.ids
      end
    end

    def find_company
      @company = Company.find_by_id params[:company_id]
      authorize @company, :manage?
    end
end
