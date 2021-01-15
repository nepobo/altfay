Rails.application.config.to_prepare do

  ::ApplicationController.module_eval do

    def find_or_set_locale
      if ::I18n.locale_available?(locale = params[:locale].try(:to_sym))
        ::I18n.locale = locale
        cookies[:locale] = {
          value: locale,
          expires: 1.year.from_now.utc
        }
      elsif ::I18n.locale_available?(locale = cookies[:locale].try(:to_sym))
        ::I18n.locale = locale
      elsif !(locale = http_accept_language.compatible_language_from(::I18n.available_locales)).nil?
        ::I18n.locale = locale
      else
        ::I18n.locale = ::I18n.default_locale
      end
      Thread.current[:globalize_locale] = ::I18n.locale
    end

    protected :default_url_options, :find_or_set_locale
  end
end