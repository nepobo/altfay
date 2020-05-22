require "file_type_icon"

class Dashboard::Users::DocumentsController < DashboardController
  before_action :find_document, only: [:edit, :update, :destroy]
  breadcrumb I18n.t("document.documents"), :dashboard_documents_path, except: :index
  
  def index
    authorize User::Document, :index?
    base_scope = current_user.documents.left_joins(:category, :owner)
    base_scope = base_scope.find_by_category(params[:document_category_id]) if params[:document_category_id].present?
    base_scope = base_scope.search_by_title(params[:search]) if params[:search].present?
    @category = current_user.document_categories.find_by_id params[:document_category_id]
    @categories = current_user.document_categories
    @documents = base_scope.ordered.page(params[:page]).per(12)  
  end
  
  def new
    @document = current_user.documents.new
    @file_size_limit = current_user.profile.document_size_limit
    authorize @document
  end
  
  def edit
    @file_size_limit = current_user.profile.document_size_limit
  end
  
  def create
    @document = current_user.documents.new(document_params)
    @file_size_limit = current_user.profile.document_size_limit
    authorize @document
    if @document.save
      flash[:success] = I18n.t("document.create_document_success")
      redirect_to dashboard_documents_path
    else
      flash.now[:alert] = I18n.t("document.create_document_error")
      render :new
    end
  end
  
  def update
    authorize @document
    @file_size_limit = current_user.profile.document_size_limit
    if @document.update_attributes(document_params)
      flash[:success] = I18n.t("document.update_document_success")
      redirect_to dashboard_documents_path
    else
      flash.now[:alert] = I18n.t("document.update_document_error")
      render :edit 
    end
  end  
  
  def destroy
    authorize @document
    if @document.destroy
      flash[:success] = I18n.t("document.destroy_document_success")
    else
      flash[:success] = I18n.t("document.destroy_document_error")
    end
    redirect_to dashboard_documents_path
  end          

  private
    def find_document
      @document = current_user.documents.find params[:id]
    end  

    def document_params
      params.require(:document).permit(:title, :attachment, :is_free, 
                                       :document_category_id, :description,
                                       :attachment_cache, :file_orig_name, :file_url, 
                                       :file_type, :file_size)
    end

end
