class Dashboard::Users::TutorsController < DashboardController
    
  def index
    authorize User::Tutor, :index?
    @tutors = if params[:search] 
      current_user.tutors
                  .ordered
                  .search_by_full_name(params[:search])
                  .page(params[:page])
                  .per(10)
    else 
      current_user.tutors
                  .ordered
                  .page(params[:page])
                  .per(10)
    end  
  end
end
