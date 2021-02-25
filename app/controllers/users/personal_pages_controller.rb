# frozen_string_literal: true

class Users::PersonalPagesController < ApplicationController

  def edit 
    @page = current_user.page
    authorize @page
    render layout: 'application_fullwidth'
  end
  
  def update
    @page = current_user.page
    authorize @page
    if @page.update_attributes(page_params)
      flash[:success] = I18n.t("personal_page.successfully_updated")
      redirect_to edit_personal_page_path(form: params[:form])
    else
      flash.now[:alert] = I18n.t("personal_page.unable_to_update")
      render :edit, params: { form: params[:form] }
    end 
  end
  
  private 
  
  def page_params
    params.require(:personal_page)
          .permit(:subdomain, :user_avatar, 
                  :short_description, :description,
                  :show_ru_version, :show_en_version, 
                  :published, translations_attributes: {})
  end
end
