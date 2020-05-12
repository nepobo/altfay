class Dashboard::Users::DocumentCategoriesController < DashboardController
  before_action :find_category, only: [:edit, :show, :update, :destroy]
  breadcrumb I18n.t("document_category.document_categories"), 
             :dashboard_document_categories_path, except: :index        
  
  def index
    @categories = current_user.document_categories.ordered.arrange
  end
  
  def new
    @category = current_user.document_categories.new
  end
  
  def edit
  end
  
  def show
  end  
  
  def create
    @category = current_user.document_categories.new(category_params)
    if @category.save
      flash[:success] = I18n.t("document_category.create_success")
      redirect_to dashboard_document_categories_path
    else
      flash.now[:error] = I18n.t("document_category.create_error")
      render :new
    end    
  end
  
  def update
    if @category.update_attributes(category_params)
      flash[:success] = I18n.t("document_category.update_success")
      redirect_to dashboard_document_categories_path
    else
      flash.now[:error] = I18n.t("document_category.update_error")
      render :edit
    end
  end  
  
  def destroy
    if @category.destroy
      flash[:success] = I18n.t("document_category.destroy_success")
    else
      flash[:success] = I18n.t("document_category.destroy_error")
    end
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
