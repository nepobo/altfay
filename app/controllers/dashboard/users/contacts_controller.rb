class Dashboard::Users::ContactsController < DashboardController
  before_action :find_contact, only: [:show, :destroy]
  
  layout "dashboard/contacts"
    
  def index
    base_scope = current_user.contacts
    base_scope = base_scope.search_by_full_name(params[:search]) if params[:search]  
    @contact = base_scope.first
    @grouped_contacts = base_scope.group_by { |c| c.full_name.first }
  end
  
  def show
    respond_to do |format|
      format.html { redirect_to dashboard_contacts_path }
      format.js
    end  
  end
  
  def destroy
    User::DeleteContact.new(current_user, @contact).perform
    redirect_to dashboard_contacts_path
  end  
  
  private 
  
    def find_contact
      @contact = current_user.contacts.find_by_uid params[:id]
    end  
  
end
