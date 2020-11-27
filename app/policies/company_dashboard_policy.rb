class CompanyDashboardPolicy < Struct.new(:user, :school_dashboard)
  
  def manage? 
    user.company_admin?
  end
   
end
