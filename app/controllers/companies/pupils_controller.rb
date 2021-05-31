class Companies::PupilsController < ApplicationController
  before_action :find_company
    
  def index
    base_scope = @company.pupils.includes(:company, :page).ordered
    @total_pupils = base_scope.size
    @search = params[:search]
    @pupils= if @search.present?
      base_scope.search_by_full_name(@search).ordered
    else
      base_scope.ordered.page(params[:page] || 1).per(24)
    end
  end
  
  def new
    @registration = SchoolRegistration.new
    @role = 'pupil'
    @groups = @company.groups.ordered
  end    
  
  def show
    @user = @company.pupils.find_by_uid params[:id]
  end
  
  def create
    policy(User).create?
    @registration = SchoolRegistration.new(registration_params)
    @role = 'pupil'
    @groups = @company.groups.ordered
	  if @registration.register
      flash[:success] = I18n.t("user.create_success")
      redirect_to company_pupils_path(@company)
    else
      flash.now[:alert] = I18n.t("user.create_error")
      render :new
    end 
  end
  
  def destroy
    @pupil = @company.pupils.find_by_uid params[:id]
    @company.remove_user(@pupil, current_user)
    redirect_to company_pupils_path(@company)
  end  
    
  private 
  
  def find_company
    @company = Company.find_by_id params[:company_id] 
    authorize @company, :manage?
  end
  
  def registration_params
    params.require(:registration)
          .permit(:first_name, :last_name, :password, :password_confirmation,
                  :time_zone, :username, :language, :company_id, :company_group_id,
                  :email, :phone, :company_role, :accepted_terms, group_ids: [], 
                  company_subject_ids: [])
  end

end  
