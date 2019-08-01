class DashboardPolicy < Struct.new(:user, :dashboard)
  def manage_documents? 
    true
  end
  
  def can_manage_personal_page?
    user.tutor?
  end   
end
