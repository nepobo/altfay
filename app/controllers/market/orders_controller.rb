class Market::OrdersController < ApplicationController
  skip_before_action :ensure_user_logged_in, only: :cart
  
  layout 'application_fullwidth'
  
  def cart
  end  

end  