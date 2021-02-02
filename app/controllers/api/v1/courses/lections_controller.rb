class Api::V1::Courses::LectionsController < DashboardApiController
  respond_to :json

  before_action :find_course_and_section
  before_action :find_lection, only: [:update, :destroy]
  
  def create
    @lection = @section.lections.new(lection_params)
    
    if @lection.save
      render partial: 'lection', locals: { lection: @lection }
    else
      render json: @lection.errors, status: :unprocessable_entity 
    end
  end  

  def update
    if @lection.update_attributes(lection_params)
      render partial: 'lection', locals: { lection: @lection }
    else
      render json: @lection.errors, status: :unprocessable_entity 
    end
  end 
  
  def destroy
    @lection.destroy
    render json: { success: true }
  end     

  private
  
  def find_course_and_section
    @course = current_user.courses.find params[:course_id]
    @section = @course.sections.find params[:section_id]
  end
  
  def find_lection
    @lection = @section.lections.find params[:id]
  end  
  
  def lection_params
    params.require(:lection).permit(:title, :description)
  end
  
end 