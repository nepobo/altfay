class Refinery::PositionsController < ApplicationController
  def show
    per_page = params[:show_by].present? ? params[:show_by] : 6
    @product_category = Shoppe::ProductCategory.where(permalink: params[:permalink]).first!
    @products =  base_products_scope.
                          includes(:product_categories, :variants).
                          root.
                          active.
                          order(price: params[:price_order] || :asc).
                          paginate(page: params[:page], per_page: per_page)
  end
  
  private 
  
  def base_products_scope 
    base_scope = if @product_category.children.any?
      Shoppe::Product.joins(:product_categorizations).where("shoppe_product_categorizations.product_category_id IN (?)", @product_category.children.pluck(:id))
    else 
      @product_category.products
    end    
  end  
end
