class UsersController < ApplicationController
  include RecordingsHelper
  include Verifier

  before_action :find_user, only: [:edit, :update, :destroy, 
                                   :update_time_zone]
  before_action :ensure_unauthenticated, only: [:new, :create]
  skip_before_action :ensure_user_logged_in, only: [:terms, :update_language]
  skip_before_action :verify_authenticity_token, only: :update_language
  skip_before_action :ensure_user_activated?, only: [:edit, :update, :destroy]

  def edit
  end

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
        redirect_to edit_user_path(@user)
      else
        # Append custom errors.
        errors.each { |k, v| @user.errors.add(k, v) }
        render :edit, params: { setting: params[:setting] }, status: 422
      end
    else 
      if @user.update_attributes(user_params)
        flash[:success] = I18n.t("info_update_success")
        redirect_to edit_user_path(@user, setting: params[:setting])
      else 
        render :edit, params: { setting: params[:setting] }, status: 422
      end  
    end
  end
  
  def update_time_zone
    if @user.update_attributes(time_zone: user_params[:time_zone])
      flash[:success] = I18n.t("info_update_success")
    else
      flash[:alert] = I18n.t("info_update_error")
    end
    redirect_back(fallback_location: root_path)  
  end  

  def destroy
    if current_user && current_user == @user
      @user.destroy
      session.delete(:user_id)
    end
    redirect_to root_path
  end

  def terms
    redirect_to '/404' unless Rails.configuration.terms

    if params[:accept] == "true"
      current_user.update_attributes(accepted_terms: true)
      login(current_user)
    end
  end
  
  def update_language
    if current_user.present?
      current_user.update_language(params[:locale])
      redirect_to redirect_back(fallback_location: root_url(locale: params[:locale]))
    else
      redirect_to root_url(locale: params[:locale])
    end    
  end

  private

  def find_user
    @user = User.find_by!(uid: params[:user_uid])
    redirect_to(root_path) && return unless @user == current_user
  end

  def ensure_unauthenticated
    redirect_to room_url(current_user.main_room) if current_user
  end

  def user_params
    params.require(:user)
          .permit(:first_name, :last_name, :email, :phone, :image, :password, 
                  :password_confirmation, :new_password, :provider, 
                  :accepted_terms, :language, :avatar, :time_zone, :username,
                  :email_notifs_disabled)
  end
end
