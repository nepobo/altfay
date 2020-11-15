# frozen_string_literal: true

class Dashboard::UsersController < DashboardController
  include RecordingsHelper
  include Verifier

  before_action :find_user, only: [:edit, :update, :destroy, 
                                   :update_time_zone, :change_interface]
  before_action :ensure_unauthenticated, only: [:new, :create]
  skip_before_action :ensure_user_logged_in, only: [:terms, :update_language]
  skip_before_action :verify_authenticity_token, only: :update_language
  skip_before_action :ensure_user_activated?, only: [:edit, :update]

  # GET /u/:user_uid/edit
  def edit
    if current_user
      redirect_to current_user.room unless @user == current_user
    else
      redirect_to dashboard_root_path
    end
  end

  # PATCH /u/:user_uid/edit
  def update
    if params[:setting] == "password"
      # Update the users password.
      errors = {}
      if @user.authenticate(user_params[:password])
        # Verify that the new passwords match.
        if user_params[:new_password] == user_params[:password_confirmation]
          @user.password = user_params[:new_password]
        else
          # New passwords don't match.
          errors[:password_confirmation] = "doesn't match"
        end
      else
        # Original password is incorrect, can't update.
        errors[:password] = "is incorrect"
      end
      if errors.empty? && @user.save
        # Notify the user that their account has been updated.
        flash[:success] = I18n.t("info_update_success")
        redirect_to dashboard_edit_user_path(@user)
      else
        # Append custom errors.
        errors.each { |k, v| @user.errors.add(k, v) }
        render :edit, params: { setting: params[:setting] }
      end
    else 
      if @user.update_attributes(user_params)
        flash[:success] = I18n.t("info_update_success")
        redirect_to dashboard_edit_user_path(@user, setting: params[:setting])
      else 
        render :edit, params: { setting: params[:setting] }
      end  
    end
  end
  
  def update_time_zone
    if @user.update_attributes(time_zone: user_params[:time_zone])
      flash[:success] = I18n.t("info_update_success")
    else
      flash[:alert] = I18n.t("info_update_error")
    end
    redirect_back(fallback_location: dashboard_root_path)  
  end  

  # DELETE /u/:user_uid
  def destroy
    if current_user && current_user == @user
      @user.destroy
      session.delete(:user_id)
    end
    redirect_to dashboard_root_path
  end

  # GET | POST /terms
  def terms
    redirect_to '/404' unless Rails.configuration.terms

    if params[:accept] == "true"
      current_user.update_attributes(accepted_terms: true)
      login(current_user)
    end
    
    render layout: "login"
  end
  
  def change_interface
    current_user.change_interface
    redirect_to current_user_default_url
  end
  
  def update_language
    current_user.update_language(params[:locale]) if current_user
    redirect_to refinery.root_url(subdomain: false, locale: params[:locale])
  end

  private

  def find_user
    @user = User.find_by!(uid: params[:user_uid])
  end

  def ensure_unauthenticated
    redirect_to dashboard_room_url(current_user.main_room) if current_user
  end

  def user_params
    params.require(:user)
          .permit(:first_name, :last_name, :email, :phone, :image, :password, 
                  :password_confirmation, :new_password, :provider, 
                  :accepted_terms, :language, :avatar, :time_zone, :username)
  end
end
