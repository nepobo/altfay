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
  
  def edit
    respond_modal_with @document
  end
  
  def update
    authorize @document
    if @document.update_attributes(document_params)
      flash[:success] = I18n.t("file.updated")
    else
      flash[:alert] = I18n.t("file.not_updated")
    end
    respond_modal_with @document, location: redirect_back_url(fallback_url: dashboard_files_path)
  end  
      

  private
    def find_document
      @document = current_user.documents.find params[:id]
    end  

    def document_params
      params.require(:document).permit(:title, :description)
    end

end
