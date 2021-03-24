class Companies::ContactsController < ApplicationController
  before_action :find_company
    
  def index
    if current_user.school_admin? 
      redirect_to tutors_company_tutor_contacts_path(@company)
    else
      redirect_to company_employees_path(@company)
    end                                        
  end
  
  def tutors
    base_scope = @company.tutors.includes(:company, :page).ordered
    @total_tutors = base_scope.size
    @search = params[:search]
    @tutors= if @search.present?
      base_scope.search_by_full_name(@search).ordered
    else
      base_scope.ordered.page(params[:page] || 1).per(24)
    end
  end
  
  def pupils
    base_scope = @company.pupils.includes(:company, :page).ordered
    @total_pupils = base_scope.size
    @search = params[:search]
    @pupils= if @search.present?
      base_scope.search_by_full_name(@search).ordered
    else
      base_scope.ordered.page(params[:page] || 1).per(24)
    end
  end    
  
  def show
    @user= @company.users.find_by_uid params[:id]
  end
    
  private 
  
  def find_company
    @company = Company.find_by_id params[:company_id] 
    authorize @company, :manage?
  end

end  
