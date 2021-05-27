class Companies::Tutors::SubjectsController < ApplicationController
  before_action :find_company
  before_action :find_tutor
  
  respond_to :html, :json
       
  def new
    @subjects = @company.subjects
    respond_modal_with @subjects
  end
  
  def create
    subjects = @company.subjects.where(id: params[:subject_ids])
    subjects.each do |subject|
      next if @tutor.company_subjects.include?(subject)
      @tutor.company_subjects << subject
    end  
    respond_modal_with @tutor, 
     location: company_tutor_path(@company, @tutor)
  end
  
  def destroy
    subject = @tutor.company_subjects.find params[:id]
    @tutor.company_subjects.delete(subject) if subject
    redirect_to company_tutor_path(@company, @tutor)
  end  
    
  private
  
  def find_company
    @company = Company.find params[:company_id]
    authorize @company, :manage?
  end  
  
  def find_tutor
    @tutor = @company.users.find_by_uid params[:tutor_id]
  end
end
