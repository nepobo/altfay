class Companies::ClientsController < ApplicationController
  skip_before_action :ensure_user_logged_in, only: :create
  before_action :find_company
  
  def index
    authorize @company, :manage?
    base_scope = @company.subscribers.ordered
    @total_clients = base_scope.size
    @search = params[:search]
    @clients = if @search.present?
      base_scope.search_by_full_name(@search).ordered
    else
      base_scope.ordered.page(params[:page] || 1).per(24)
    end
  end
  
  def show
    authorize @company, :manage?
    @client = @company.subscribers.find_by_uid params[:id]
  end
  
  #subscription from organizations page
  def create
    @subscription = @company.add_subscriber(current_user) if current_user
    respond_to do |format|
      format.js
    end 
  end  
  
  private 
  
    def find_company
      @company = Company.find_by_id params[:company_id]
    end  

end  
