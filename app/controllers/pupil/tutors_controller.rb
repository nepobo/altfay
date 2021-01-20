class Pupil::TutorsController < ApplicationController
  before_action :find_tutor, except: :index
  
  layout 'application_nosidebar'
  
  respond_to :html, :json
    
  def index
    base_scope = current_user.tutors.includes(:page)
    base_scope = base_scope.search_by_full_name(params[:search]) if params[:search]
    @search = params[:search]
    @tutors = base_scope.ordered
  end
  
  def open_unsubscribe_modal
    respond_modal_with @tutor
  end  
  
  def destroy
    User::DeleteContact.new(current_user, @tutor).perform
    redirect_to pupil_tutors_path
  end
  
  private 
  
  def find_tutor
    @tutor = current_user.tutors.find_by_uid params[:id]
  end  
  
end
