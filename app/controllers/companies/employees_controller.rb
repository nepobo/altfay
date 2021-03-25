class Companies::EmployeesController < ApplicationController
  before_action :find_company
    
  def index
    base_scope = @company.users.ordered
    @total_employees = base_scope.size
    @search = params[:search]
    @employees = if @search.present?
      base_scope.search_by_full_name(@search).ordered
    else
      base_scope.ordered.page(params[:page] || 1).per(24)
    end                                  
  end
  
  def show
    @employee = @company.users.find_by_uid params[:id]
  end
  
  private 
  
    def find_company
      @company = Company.find_by_id params[:company_id]
      authorize @company, :manage?
    end  

end  
