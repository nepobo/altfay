require "file_type_icon"

class Dashboard::Users::Groups::DocumentsController < DashboardController
  before_action :find_groups
  before_action :find_group
         
  def index
    @group_documents = @group.documents.ordered
    @group_categories = @group.document_categories.ordered.arrange
    @categories = current_user.document_categories.ordered.arrange
    @added_categories = @group.document_categories_with_descendants.ordered
  end
  
  def show_categories_list
    @added_categories = @group.document_categories_with_descendants.ordered
    @categories = current_user.document_categories.ordered.arrange
    respond_to do |format|
      format.js
      format.html { redirect_to dashboard_group_documents_path(@group) }
    end
  end
  
  def show_documents_list
    @group_documents = @group.added_documents
    @documents = current_user.documents.ordered
    respond_to do |format|
      format.js
      format.html { redirect_to dashboard_group_documents_path(@group) }
    end
  end
  
  def bulk_create
    @group.add_document_categories(params[:document_category_ids]) if params[:document_category_ids].present?
    @group.add_documents(params[:document_ids]) if params[:document_ids]
    redirect_to dashboard_group_documents_path(@group)
  end
  
  def bulk_destroy
    @group.delete_content(params[:document_category_ids], "User::DocumentCategory") if params[:document_category_ids].present?
    @group.delete_content(params[:document_ids], 'User::Document')
    redirect_to dashboard_group_documents_path(@group)
  end
  
  def destroy_document
    @group.delete_content([params[:id]], 'User::Document')
    redirect_to dashboard_group_documents_path(@group)
  end   
  
  def destroy_document_category
    @group.delete_content([params[:id]], 'User::DocumentCategory')
    redirect_to dashboard_group_documents_path(@group)
  end
    
  private
  
    def find_groups
      @groups = current_user.groups.ordered 
    end 
  
    def find_group
      @group = current_user.groups.find params[:group_id]
    end
end
