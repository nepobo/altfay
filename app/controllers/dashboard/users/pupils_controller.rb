class Dashboard::Users::PupilsController < DashboardController
    
  def index
    authorize User::Pupil, :index?
    @pupils = if params[:search] 
      current_user.pupils
                  .ordered
                  .search_by_full_name(params[:search])
                  .page(params[:page])
                  .per(10)
    else 
      current_user.pupils
                  .ordered
                  .page(params[:page])
                  .per(10)
    end  
  end
end
