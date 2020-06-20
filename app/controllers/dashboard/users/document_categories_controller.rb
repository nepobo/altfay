class Dashboard::Users::DocumentCategoriesController < DashboardController
  before_action :find_category, only: [:edit, :show, :update, :destroy]
  
  layout "dashboard/files"
  
  respond_to :html, :json      
  
  def index
    @categories = current_user.document_categories.ordered.arrange
  end
  
  def new
    @category = current_user.document_categories.new
    respond_modal_with @category
  end
  
  def edit
    respond_modal_with @category
  end
  
  def show
  end  
  
  def create
    @category = current_user.document_categories.new(category_params)
    if @category.save
      flash[:success] = I18n.t("document_category.create_success")
    else
      flash[:alert] = I18n.t("document_category.create_error")
    end
    respond_modal_with @category, location: dashboard_document_categories_path    
  end
  
  def update
    if @category.update_attributes(category_params)
      flash[:success] = I18n.t("document_category.update_success")
    else
      flash[:alert] = I18n.t("document_category.update_error")
    end
    respond_modal_with @category, location: dashboard_document_categories_path 
  end  
  
  def destroy
    @category.destroy
    redirect_to dashboard_document_categories_path
  end          

  private
  
    def find_category
      @category = current_user.document_categories.find params[:id]
    end
    
    def category_params
      params.require(:document_category).permit(:title, :parent_id)
    end

end
