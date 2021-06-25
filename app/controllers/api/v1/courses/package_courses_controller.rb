class Api::V1::Courses::PackageCoursesController < DashboardApiController
  respond_to :json

  before_action :find_package

  def index
    @courses = @package.courses.ordered
  end

  def create
    course_ids = params[:package_items].map(&:to_i)
    if course_ids.any? && @package.add_courses(course_ids)
      render json: { success: true }
    else
      render json: { success: false }
    end
  end

  def delete_courses
    course_ids = params[:package_items].map(&:to_i)
    @package.delete_courses(course_ids) if course_ids.any?
    render json: { success: true }
  end

  private

  def find_package
    @package = current_user.courses.find params[:course_id]
  end
end