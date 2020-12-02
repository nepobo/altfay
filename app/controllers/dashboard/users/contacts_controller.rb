class Dashboard::Users::ContactsController < DashboardController
  before_action :find_contact, except: :index
  
  respond_to :html, :json
    
  def index
    base_scope = current_user.contacts.includes(:company, :page)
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
  
  def groups_list
    @groups = current_user.groups.ordered
    respond_modal_with @groups
  end
  
  def search_groups
    @groups = current_user.groups.ordered
    @search = params[:search]
    @groups = @groups.with_name(@search) if @search.present?
  end
  
  def add_to_group
    @group = current_user.groups.find params[:group_id]
    @group.add_members([@contact.id])
  end
  
  def delete_from_group
    @group = current_user.groups.find params[:group_id]
    @group.delete_members([@contact.id])
  end    
  
  private 
  
    def find_contact
      @contact = current_user.contacts.find_by_uid params[:id]
    end  
  
end
