class Dashboard::Companies::Contacts::AssignmentsController < DashboardController
  before_action :find_company
  before_action :find_contact
  
  respond_to :html, :json
       
  def new
    @groups = @company.groups.ordered
    respond_modal_with @groups
  end
  
  def create
    groups = @company.groups.where(id: params[:group_ids])
    groups.each do |group|
      next if @contact.company_assignments
                      .exists?(company_group_id: group.id)
    @contact.company_assignments
            .create({company_id: @company.id, company_group_id: group.id})                 
    end  
    respond_modal_with @contact, 
     location: dashboard_company_contact_path(@company, @contact)
  end
  
  def destroy
    assignment = @contact.company_assignments.find params[:id]
    assignment.destroy if assignment
    redirect_to dashboard_company_contact_path(@company, @contact)
  end  
    
  private
  
  def find_company
    @company = Company.find params[:company_id]
  end  
  
  def find_contact
    @contact = @company.users.find_by_uid params[:contact_id]
  end
end
