class Api::V1::CoursesController < DashboardApiController
  respond_to :json

  before_action :init_course
  
  def show
  end
  
  def update
    if @course.update(course_params)
      render partial: 'course', locals: { course: @course }
    else
      render json: @course.errors, status: :unprocessable_entity 
    end
  end    

  private
  
  def init_course
    @course = current_user.courses.find params[:id]
  end  
  
  def course_params
    params.require(:course).permit(:title, 
                                   :sub_title, 
                                   :course_category_id,
                                   :description,
                                   :image)
  end
  
end  