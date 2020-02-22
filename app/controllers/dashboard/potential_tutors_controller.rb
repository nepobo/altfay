class Dashboard::PotentialTutorsController < DashboardController

  def create
    potential_tutor = PotentialTutor.new(user_id: current_user.id,
                                         message: potential_tutor_params[:message])
    if potential_tutor.save
      flash[:success] = I18n.t("potential_tutor.create_success_message")
    else
      flash[:alert] = potential_tutor.errors.full_messages.join(", ")
    end   
    redirect_back(fallback_location: dashboard_root_path)
  end
  
  private
  
    def potential_tutor_params
      params.require(:potential_tutor).permit(:message)
    end
end
