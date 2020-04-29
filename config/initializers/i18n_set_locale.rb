Rails.application.config.to_prepare do
  ::RoutingFilter::RefineryLocales.class_eval do
    def around_recognize(path, env, &block)
      explicitly_set = false
      
      if path =~ %r{^/(#{::Refinery::I18n.locales.keys.join('|')})(/|$)}
        path.sub! %r(^/(([a-zA-Z\-_])*)(?=/|$)) do
          ::I18n.locale = $1
          ''
        end
        path.sub!(%r{^$}) { '/' }
        explicitly_set = true
      else
        ::I18n.locale = ::Refinery::I18n.default_frontend_locale
      end
      

      yield.tap do |params|
        params[:locale] = ::I18n.locale.to_s if explicitly_set == true
      end
    end
    
    #def around_generate(params, &block)
    #  locale = params.delete(:locale) || ::I18n.locale
    #
    #  yield.tap do |result|
    #    result = result.is_a?(Array) ? result.first : result
    #    if ::Refinery::I18n.url_filter_enabled? and
    #       locale != ::Refinery::I18n.default_frontend_locale and
    #       result !~ %r{^/(#{Refinery::Core.backend_route}|wymiframe)}
    #      result.sub!(%r(^(http.?://[^/]*)?(.*))) { "#{$1}/#{locale}#{$2}" }
    #    end
    #  end
    #end
  end

  ::ApplicationController.module_eval do

    def find_or_set_locale
      if true #::Refinery::I18n.enabled?

        #order of precendence for setting the locale is:
        # - explicitly-requested locale (i.e. in params[:locale]) which is then stored in a cookie if params[:remember] == "true"
        # - locale from cookie
        # - first appropriate locale from browser accept-language header
        # - default locale (:en)
        if ::Refinery::I18n.has_locale?(locale = params[:locale].try(:to_sym))
          ::I18n.locale = locale
          cookies[:locale] = {
            :value => locale,
            :expires => 1.year.from_now.utc
          }
        elsif ::Refinery::I18n.has_locale?(locale = cookies[:locale].try(:to_sym))
          ::I18n.locale = locale
        elsif !(locale = http_accept_language.compatible_language_from(::Refinery::I18n.frontend_locales)).nil?
          ::I18n.locale = locale
        else
          ::I18n.locale = ::Refinery::I18n.default_locale
        end
        Thread.current[:globalize_locale] = ::I18n.locale
        #stick the territory in a permanent cookie if it's sensible (not en-DE or something)
      end
    end

    #prepend_before_action :find_or_set_locale
    protected :default_url_options, :find_or_set_locale
  end
end