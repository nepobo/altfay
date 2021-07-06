class Api::V1::Courses::PackageItemsController < DashboardApiController
  respond_to :json

  before_action :find_package

  def index
    @package_items = @package.package_items.ordered
  end

  def create
    course_ids = params[:package_items].map(&:to_i)
    if course_ids.any? && @package.add_courses(course_ids, params[:update_licenses])
      render json: { success: true }
    else
      render json: { success: false }
    end
  end

  def delete_items
    course_ids = params[:package_items].map(&:to_i)
    @package.delete_courses(course_ids, params[:update_licenses]) if course_ids.any?
    render json: { success: true }
  end

  def sort
    params[:package_items].each_with_index do |id, index|
      package_item = @package.package_items.find_by_id id
      package_item.update_attributes(position: index + 1) if package_item
    end
    render json: { success: true }
  end

  private

  def find_package
    @package = current_user.courses.find params[:course_id]
  end
end