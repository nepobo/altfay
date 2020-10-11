require "file_type_icon"

class Dashboard::Users::DocumentsController < DashboardController
  before_action :find_document, only: [:edit, :update, :destroy]
  
  respond_to :html, :json
  
  def index
    authorize User::Document, :index?
    base_scope = current_user.documents.left_joins(:category, :owner)
    base_scope = base_scope.find_by_category(params[:document_category_id]) if params[:document_category_id].present?
    base_scope = base_scope.search_by_title(params[:search]) if params[:search].present?
    per_page = params[:per_page].present? ? params[:per_page].to_i : 12
    @category = current_user.document_categories.find_by_id params[:document_category_id]
    @categories = current_user.document_categories
    @documents = if params[:document_category_id].present? 
      base_scope.ordered
    else 
      base_scope.ordered.page(params[:page]).per(per_page) 
    end  
  end
  
  def new
    @document = current_user.documents.new
    @file_size_limit = current_user.document_file_size_limit
    #authorize @document
    session[:document_category_id] = params[:document_category_id]
    respond_modal_with @document
  end
  
  def edit
    @file_size_limit = current_user.profile.document_size_limit
    session[:document_category_id] = params[:document_category_id]
    respond_modal_with @document
  end
  
  def create
    @document = current_user.documents.new(document_params)
    @file_size_limit = current_user.document_file_size_limit
    #authorize @document
    if @document.save
      flash[:success] = I18n.t("document.create_document_success")
    else
      flash[:alert] = I18n.t("document.create_document_error")
    end
    if request.referer && request.referer.include?("dashboard/documents")
      respond_modal_with @document, location: dashboard_documents_path(document_category_id: session[:document_category_id])
      session.delete(:document_category_id)
      return
    end
    @open_conv_attachments_popup = request.referer && request.referer.include?("dashboard/users/conversations") 
    @open_homework_attachments_popup = request.referer && request.referer.include?("dashboard/users/homeworks") 
  end
  
  def update
    authorize @document
    @file_size_limit = current_user.profile.document_size_limit
    if @document.update_attributes(document_params)
      flash[:success] = I18n.t("document.update_document_success")
    else
      flash[:alert] = I18n.t("document.update_document_error")
    end
    respond_modal_with @document, location: dashboard_documents_path(document_category_id: session[:document_category_id])
  end  
  
  def destroy
    authorize @document
    @document.destroy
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
