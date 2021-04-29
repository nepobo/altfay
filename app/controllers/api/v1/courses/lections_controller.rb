class Api::V1::Courses::LectionsController < DashboardApiController
  respond_to :json

  before_action :find_course_and_section
  before_action :find_lection, only: [:update, 
                                      :destroy,
                                      :add_content,
                                      :add_survey,
                                      :add_resources,
                                      :add_link,
                                      :remove_resource,
                                      :remove_link]
  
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
  
  def add_content
    if params[:file_id] &&
       (file = current_user.files.find_by_id params[:file_id]).present? && 
        @lection.update_attributes(content_id: file.id, 
                                   content_type: 'User::File')
      render partial: 'lection', locals: { lection: @lection }                            
    else  
      render json: { success: false }
    end
  end
  
  def add_survey
    if params[:survey_id] &&
       (survey = current_user.surveys.find_by_id params[:survey_id]).present? && 
        @lection.update_attributes(content_id: survey.id, 
                                   content_type: survey.class.name)
      render partial: 'lection', locals: { lection: @lection }                            
    else  
      render json: { success: false }
    end
  end
  
  def add_link
    if params[:link] &&
      (link = @lection.links.new(link_params)) &&
      link.save
      render partial: 'lection', locals: { lection: @lection }                            
    else  
      render json: { success: false }
    end
  end
  
  def add_resources
    if params[:file_ids] &&
       @lection.add_resources(file_ids: params[:file_ids])
      render partial: 'lection', locals: { lection: @lection }                            
    else  
      render json: { success: false }
    end
  end
  
  def remove_resource
    resource = @lection.resources.find params[:resource_id]
    resource.destroy if resource
    render partial: 'lection', locals: { lection: @lection }
  end
  
  def remove_link
    link = @lection.links.find params[:link_id]
    link.destroy if link
    render partial: 'lection', locals: { lection: @lection }
  end 
  
  def sort 
    params[:lections].each_with_index do |id, index|
      lection = @section.lections.find_by_id id
      lection.update_attributes(position: index + 1) if lection
    end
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
  
  def link_params
    params.require(:link).permit(:name, :url)
  end
    
end 