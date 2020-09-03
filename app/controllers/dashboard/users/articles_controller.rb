class Dashboard::Users::ArticlesController < DashboardController
  before_action :find_article, only: [:edit, :update, :destroy, :publish, :unpublish]
  breadcrumb I18n.t("article.articles"), :dashboard_articles_path, except: :index
  
  def index
    @articles = if params[:search] 
      current_user.articles
                  .ordered
                  .with_title(params[:search])
                  .page(params[:page])
                  .per(5)
    else 
      current_user.articles
                  .ordered
                  .page(params[:page])
                  .per(5)
    end  
  end
  
  def new
    @article = current_user.articles.new
  end
  
  def edit  
  end
  
  def create
    @article = current_user.articles.new(article_params)
    if @article.save
      flash[:success] = I18n.t("article.create_article_success")
      redirect_to dashboard_articles_path
    else
      flash.now[:error] = I18n.t("article.create_article_error")
      render :new
    end    
  end
  
  def update
    if @article.update_attributes(article_params)
      flash[:success] = I18n.t("article.update_article_success")
      redirect_to dashboard_articles_path
    else
      flash.now[:error] = I18n.t("article.update_article_error")
      render :edit 
    end
  end  
  
  def destroy
    if @article.destroy
      flash[:success] = I18n.t("article.destroy_article_success")
    else
      flash[:success] = I18n.t("article.destroy_article_error")
    end
    redirect_to dashboard_articles_path
  end
  
  def publish
    if @article.publish
      flash[:success] = I18n.t("article.publish_article_success")
    else
      flash[:success] = I18n.t("article.publish_article_error")
    end
    redirect_to dashboard_articles_path
  end 
  
  def unpublish
    if @article.unpublish
      flash[:success] = I18n.t("article.unpublish_article_success")
    else
      flash[:success] = I18n.t("article.unpublish_article_error")
    end
    redirect_to dashboard_articles_path
  end      

  private
    def find_article
      @article = current_user.articles.find params[:id]
    end  

    def article_params
      params.require(:article).permit(:title, :sub_title, :content, :published,
                                      :hero_image, :teaser)
    end
end
