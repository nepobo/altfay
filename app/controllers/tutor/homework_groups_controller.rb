class Tutor::HomeworkGroupsController < ApplicationController
  before_action :find_groups
    
  def index
    authorize Homework, :index?
    @homeworks = current_user.homeworks
                             .includes(:homework_groups, :groups, :subject)
                             .ordered
  end
  
  private 
  
  def find_groups
    @groups = current_user.all_groups.kept.ordered
  end  

end  