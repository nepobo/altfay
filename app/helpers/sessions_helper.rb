# frozen_string_literal: true

module SessionsHelper
  def login(user)
    session[:user_id] = user.id

    if Rails.configuration.enable_sms_verification
      check_phone_verified(user)
    else 
      room = user.tutor? ? user.main_room : user.main_tutor.main_room
      redirect_to dashboard_room_path(room)
    end
  end

  # If email verification is disabled, or the user has verified, go to their room
  def check_phone_verified(user)
    if user.activated?
      # Get the url to redirect the user to
      #url = if cookies[:return_to] && cookies[:return_to] != dashboard_root_url
      #  cookies[:return_to]
      #else
      #  dashboard_room_url(user.main_room)
      #end

      # Delete the cookie if it exists
      #cookies.delete :return_to if cookies[:return_to]
      
      room = user.tutor? ? user.main_room : user.main_tutor.main_room
      redirect_to dashboard_room_path(room)
      #redirect_to dashboard_room_url(user.main_room)
    else
      redirect_to dashboard_account_activation_url(user)
    end
  end

  def logout
    session.delete(:user_id) if current_user
  end
  
  # Retrieves the current user.
  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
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
