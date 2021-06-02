class Tutor::Groups::CoursesController < ApplicationController
  before_action :find_group
       
  def index
    @group_courses = @group.courses.ordered
    @courses = current_user.courses
                           .enabled_for_distribution
                           .ordered
  end
      
  def bulk_create
    @group.add_courses(params[:course_ids]) if params[:course_ids].present?
    redirect_to tutor_group_courses_path(@group)
  end
  
  def bulk_destroy
    @group.delete_content(params[:course_ids], "Course::Entity") if params[:course_ids].present?
    redirect_to tutor_group_courses_path(@group)
  end
  
  def destroy
    @group.delete_courses([params[:id]])
    redirect_to tutor_group_courses_path(@group)
  end   
    
  private
  
  def find_group
    @group = current_user.all_groups.find params[:group_id]
  end
end
