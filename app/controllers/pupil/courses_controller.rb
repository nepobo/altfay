class Pupil::CoursesController < ApplicationController
  before_action :init_licenses, only: :index
  before_action :init_course_license, only: [:show, :lecture]

  def index
    @search = params[:search]
    @licenses = @licenses.with_title(@search) if @search
    @licenses = @licenses.ordered
  end

  def show
    @license.start unless @license.started?

    if @course.package?
      @licenses = @license.package_licenses_for_user(current_user)
    else
      lection = @license.last_visited_lection
      redirect_to pupil_course_lection_path(@course,
                                            lection,
                                            license_id: @license.id) if lection
    end
  end

  def lecture
    @lection = @course.lections.find params[:lection_id]
    @trackers = @license.lection_trackers
    render layout: 'course'
  end

  private

  def init_licenses
    @licenses = current_user.course_licenses
                            .includes(course: [{category: :translations}, :user])
                            .kept
                            .root
  end

  def init_course_license
    @course = current_user.licensed_courses
                          .find_by_slug params[:id]

    unless @course
      redirect_to pupil_courses_path, alert: t('.unable_find_course')
      return
    end

    @license = current_user.course_licenses
                           .kept
                           .find_by_id params[:license_id]

    unless @license
      redirect_to pupil_courses_path, alert: t('.unable_find_course_license')
      return
    end
  end

end