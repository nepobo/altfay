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

  # Retrieves the current user.
  def current_user
    @current_user ||= User.find_by_remember_token(cookies[:remember_token]) if cookies[:remember_token]
  end

  def generate_checksum(user_domain, redirect_url, secret)
    string = user_domain + redirect_url + secret
    OpenSSL::Digest.digest('sha1', string).unpack("H*").first
  end

  def parse_user_domain(hostname)
    return hostname.split('.').first if Rails.configuration.url_host.empty?
    Rails.configuration.url_host.split(',').each do |url_host|
      if hostname.include?(url_host)
        return hostname.chomp(url_host).chomp('.')
      end
    end
    ''
  end

  def omniauth_options(env)
    gl_redirect_url = (Rails.env.production? ? "https" : env["rack.url_scheme"]) + "://" + env["SERVER_NAME"] + ":" +
        env["SERVER_PORT"]
    user_domain = parse_user_domain(env["SERVER_NAME"])
    env['omniauth.strategy'].options[:customer] = user_domain
    env['omniauth.strategy'].options[:gl_redirect_url] = gl_redirect_url
    env['omniauth.strategy'].options[:default_callback_url] = Rails.configuration.gl_callback_url
    env['omniauth.strategy'].options[:checksum] = generate_checksum(user_domain, gl_redirect_url,
      Rails.configuration.launcher_secret)
  end

  def google_omniauth_hd(env, hd)
    hd_opts = hd.split(',')
    env['omniauth.strategy'].options[:hd] =
      if hd_opts.empty?
        nil
      elsif hd_opts.length == 1
        hd_opts[0]
      else
        hd_opts
      end
  end
end
