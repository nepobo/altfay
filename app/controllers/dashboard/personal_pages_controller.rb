# frozen_string_literal: true

class Dashboard::PersonalPagesController < DashboardController
  def edit 
    @page = current_user.personal_page
  end
  
  def update
    @page = current_user.personal_page
    if @page.update_attributes(page_params)
      flash[:success] = I18n.t("personal_page.successfully_updated")
      redirect_to dashboard_edit_personal_page_path(current_user, form: params[:form])
    else
      flash.now[:alert] = I18n.t("personal_page.unable_to_update")
      render :edit, params: { form: params[:form] }
    end 
  end
  
  private 
  
  def page_params
    params.require(:personal_page).permit(:subdomain, :user_avatar, 
                                          :short_description, :description, :published)
  end
end
