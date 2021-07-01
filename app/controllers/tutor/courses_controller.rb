class Tutor::CoursesController < ApplicationController
  before_action :init_courses

  respond_to :html, :json

  def index
    @search = params[:search]
    @courses = if @search.present?
      @courses.with_title(@search).ordered
    else
      @courses.ordered.page(params[:page] || 1).per(12)
    end
  end

  def new
    course_type = params[:type] == 'package' ?
                   Course::PackageCourse.name :
                   Course::GeneralCourse.name
    @course = current_user.courses.new(type: course_type)
  end

  def edit
  end

  def show
    @course = @courses.find_by_id params[:id]
  end

  def create
    @course = current_user.courses.new(course_params)

    if @course.save
      flash[:success] = t('.success')
      redirect_to tutor_course_path(@course.id)
    else
      flash.now[:alert] = t('.error')
      render :new, status: 422
    end
  end

  def details
  end

  def curriculum
  end

  def price
  end

  def publication
  end

  def users
  end

  def package_items
  end

  def preview
    @course = @courses.find_by_slug params[:id]
    lection = @course.lections.ordered.first
    if lection
      redirect_to tutor_course_lection_path(@course,
                                            lection,
                                            package_slug: params[:package_slug])
      return
    end
  end

  def preview_package
    @package = @courses.find_by_slug params[:id]
    @package_courses = @package.courses
  end

  def lecture
    @course = @courses.find_by_slug params[:course_slug]
    @lection = @course.lections.find params[:lection_id]
    @return_url = params[:package_slug].present? ?
                  preview_package_tutor_course_path(params[:package_slug]) :
                  tutor_course_path(@course.id)
    @trackers = Course::LectionTracker.none
    render layout: 'course'
  end

  def export_users
    @course = @courses.find_by_id params[:id]
    @licenses = @course.licenses
    respond_to do |format|
      format.xlsx {
        response.headers[
          'Content-Disposition'
        ] = "attachment; filename=#{@course.title}.xlsx"
      }
      format.html { redirect_to tutor_course_users_path(@course.id) }
    end
  end

  private

    def course_params
      params.require(:course_entity).permit(:title, :course_category_id, :type)
    end

    def init_courses
      @courses = current_user.courses.includes(:category)
    end
end