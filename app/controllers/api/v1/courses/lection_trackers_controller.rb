class Api::V1::Courses::LectionTrackersController < DashboardApiController
  respond_to :json

  before_action :find_license_and_lection, only: [:create, :complete_lection]

  def index
    #@trackers = @license.lection_trackers
  end

  def create
    @tracker = update_or_create_tracker
    if @tracker
      @tracker.complete if @lection.document? || @lection.recording?
      render partial: 'tracker', locals: { tracker: @tracker }
    else
      render json: { success: false }
    end
  end

  def complete_lection
    @tracker = update_or_create_tracker

    if @tracker && @tracker.complete
      render partial: 'tracker', locals: { tracker: @tracker }
    else
      render json: { success: false }
    end
  end

  private

  def find_license_and_lection
    @course = Course::Entity.find params[:course_id]
    @lection = @course.lections.find params[:lection_id]
    @license = current_user.course_licenses.find params[:license_id]
  end

  def update_or_create_tracker
    tracker = @license.lection_trackers
                      .where(lection_id: @lection.id)
                      .first
    if tracker
      tracker.update_attributes(last_visited_at: Time.zone.now)
      return tracker
    end

    @license.lection_trackers.create(lection_id: @lection.id,
                                     last_visited_at: Time.zone.now)
  end

end