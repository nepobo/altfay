require "file_type_icon"

class Dashboard::Users::Groups::DocumentsController < DashboardController
  before_action :find_group
  #breadcrumb I18n.t("group.groups"), :dashboard_groups_path
  #breadcrumb -> { User::Group.find_by_id(params[:group_id]).try(:name) }, 
  #           -> { dashboard_group_path(@group) }
       
  def index
    base_scope = @group.documents
    base_scope = base_scope.search_by_title(params[:search]) if params[:search].present?
    @documents = base_scope.ordered.page(params[:page]).per(10)
    @not_added_documents = @group.not_added_owner_documents
  end
  
  def bulk_create
    @group.add_documents(params[:document_ids]) if params[:document_ids]
    redirect_to dashboard_group_documents_path(@group)
  end
  
  def bulk_destroy
    @group.delete_content(params[:document_ids], 'User::Document')
    redirect_to dashboard_group_documents_path(@group)
  end    
    
  private
  
    def find_group
      @group = current_user.groups.find params[:group_id]
    end
end
