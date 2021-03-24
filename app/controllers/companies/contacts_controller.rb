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
    @pupils = @company.pupils.includes(:company, :page).ordered
    @pupils = @pupils.search_by_full_name(params[:search]) if params[:search]
  end    
  
  def show
    @contact = @company.users.find_by_uid params[:id]
    base_scope = if @contact.school_pupil? 
      @company.pupils.includes(:company, :page).ordered
    else
      @company.tutors.includes(:company, :page).ordered
    end
    base_scope = base_scope.search_by_full_name(params[:search]) if params[:search]
    @grouped_contacts = base_scope.group_by { |c| c.full_name.first }
  end
  
  def show_pupil
    @contact = @company.users.find_by_uid params[:id]
  end  
  
  private 
  
  def find_company
    @company = Company.find_by_id params[:company_id] 
    authorize @company, :manage?
  end

end  
