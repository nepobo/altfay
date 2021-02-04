class Api::V1::Courses::SectionsController < DashboardApiController
  respond_to :json

  before_action :find_course
  
  def index
    @sections = @course.sections.ordered
  end  
  
  def create
    @section = @course.sections.new(section_params)
    
    if @section.save
      render partial: 'section', locals: { section: @section }
    else
      render json: @section.errors, status: :unprocessable_entity 
    end
  end  

  def update
    @section = @course.sections.find params[:id]
    
    if @section.update_attributes(section_params)
      render partial: 'section', locals: { section: @section }
    else
      render json: @section.errors, status: :unprocessable_entity 
    end
  end 
  
  def destroy
    section = @course.sections.find params[:id]
    section.destroy
    render json: { success: true }
  end
  
  def sort 
    params[:sections].each_with_index do |id, index|
      section = @course.sections.find_by_id id
      section.update_attributes(position: index + 1) if section
    end
    render json: { success: true }
  end      

  private
  
  def find_course
    @course = current_user.courses.find params[:course_id]
  end  
  
  def section_params
    params.require(:section).permit(:title, :description)
  end
  
end 