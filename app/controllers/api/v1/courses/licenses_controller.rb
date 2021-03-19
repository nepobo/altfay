class Api::V1::Courses::LicensesController < DashboardApiController
  respond_to :json

  before_action :find_course
  
  def index
    @licenses = @course.licenses
  end

  private
  
  def find_course
    @course = current_user.courses.find params[:course_id]
  end  
  
end