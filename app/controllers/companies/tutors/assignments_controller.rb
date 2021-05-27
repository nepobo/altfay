class Companies::Tutors::AssignmentsController < ApplicationController
  before_action :find_company
  before_action :find_tutor
  
  respond_to :html, :json
       
  def new
    @groups = @company.groups.ordered
    respond_modal_with @groups
  end
  
  def create
    groups = @company.groups.where(id: params[:group_ids])
    groups.each do |group|
      next if @tutor.company_assignments
                    .exists?(company_group_id: group.id)
    @tutor.company_assignments
          .create({company_id: @company.id, company_group_id: group.id})                 
    end  
    respond_modal_with @tutor, 
     location: company_tutor_path(@company, @tutor)
  end
  
  def destroy
    assignment = @tutor.company_assignments.find params[:id]
    assignment.destroy if assignment
    redirect_to company_tutor_path(@company, @tutor)
  end  
    
  private
  
  def find_company
    @company = Company.find params[:company_id]
  end  
  
  def find_tutor
    @tutor = @company.users.find_by_uid params[:tutor_id]
  end
end
