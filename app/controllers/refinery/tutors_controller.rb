class Refinery::TutorsController < ApplicationController
  def index
    #per_page = params[:show_by].present? ? params[:show_by] : 6
    #products = if params[:search].present? 
    #  find_products_by_search_text
    #else   
    #  Shoppe::Product.includes(:product_categories, :variants).root.active
    #end    
    #@products = products.order(price: params[:price_order] || :asc).
    #                     paginate(page: params[:page], per_page: per_page)
    @tutors = User.joins(:page).where("user_personal_pages.published IS TRUE")
    @occupations = Occupation.root
  end

end
