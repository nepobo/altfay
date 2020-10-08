# frozen_string_literal: true

module SessionsHelper
  def login(user, remember_me=false)
    if remember_me
			cookies[:remember_token] = { value: user.remember_token, 
                                   expires: Time.now + 1.year,
                                   domain: ".#{app_config.host}"
                                 }
		else
			cookies[:remember_token] = { value: user.remember_token, 
                                   domain: ".#{app_config.host}"
                                 }
		end

    if Rails.configuration.enable_sms_verification
      check_phone_verified(user)
    else 
      redirect_to return_to_url(user)
      #redirect_to dashboard_meetings_path
    end
  end

  def check_phone_verified(user)
    if user.activated?
      redirect_to return_to_url(user)
    else
      redirect_to dashboard_account_activation_url(user)
    end
  end

  def return_to_url(user)
    url = if session[:return_to] && session[:return_to] != dashboard_root_url
      session[:return_to]
    else
      if user.company_admin? && user.interface_admin?
        dashboard_company_subscriptions_path(user.curated_company)
      else  
        dashboard_contacts_url
      end  
    end

    session.delete :return_to if session[:return_to]

    url
  end

  def logout
    cookies.delete(:remember_token)
  end
  
  def logout_all
    cookies.delete(:remember_token, domain: :all)
  end  

end
