class Dashboard::Users::DocumentsController < DashboardController
  before_action :find_document, only: [:edit, :update, :destroy]
  breadcrumb I18n.t("document.documents"), :dashboard_documents_path, except: :index
  
  def index
    if current_user.tutor? 
      @documents = current_user.documents.all
    else 
      @documents = User::Document.accessible_for(current_user)
    end    
  end
  
  def new
    @document = current_user.documents.new
    authorize @document
  end
  
  def edit  
  end
  
  def create
    @document = current_user.documents.new(document_params)
    authorize @document
    if @document.save
      flash[:success] = I18n.t("document.create_document_success")
      redirect_to dashboard_documents_path
    else
      puts @document.errors.full_messages
      flash.now[:alert] = I18n.t("document.create_document_error")
      render :new
    end
  end
  
  def update
    authorize @document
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
      params.require(:document).permit(:title, :attachment, 
                                       :is_free, :description,
                                       :attachment_cache)
    end

end
