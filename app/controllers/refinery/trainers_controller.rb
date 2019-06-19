class Refinery::TrainersController < ApplicationController
  def index
    #per_page = params[:show_by].present? ? params[:show_by] : 6
    #products = if params[:search].present? 
    #  find_products_by_search_text
    #else   
    #  Shoppe::Product.includes(:product_categories, :variants).root.active
    #end    
    #@products = products.order(price: params[:price_order] || :asc).
    #                     paginate(page: params[:page], per_page: per_page)
    @personal_pages = User::PersonalPage.all 
  end

  def show
    @product_category = Shoppe::ProductCategory.where(permalink: params[:permalink]).first!
    @product =  Shoppe::Product.active.where(permalink: params[:product_permalink]).first!
  end
  
  private 
  
  def find_products_by_search_text
    products = Shoppe::Product.joins(:translations, :product_categories).root.active
    #products = products.where("shoppe_product_categories.id = ?", params[:search_category]) if params[:search_category].to_i > 0
    products = products.where("LOWER(shoppe_product_translations.name) like ?", "%#{params[:search].downcase}%") unless params[:search].blank?
  end  
end
