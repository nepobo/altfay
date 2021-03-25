class Companies::ClientsController < ApplicationController
  before_action :find_company
  
  def index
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
    @client = @company.subscribers.find_by_uid params[:id]
  end
  
  def create
    @subscription = @company.add_subscriber(current_user)
    respond_to do |format|
      format.js
    end 
  end  
  
  private 
  
    def find_company
      @company = Company.find_by_id params[:company_id]
      authorize @company, :manage?
    end  

end  
