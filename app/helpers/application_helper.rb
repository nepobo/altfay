require 'bbb_api'

module ApplicationHelper
  include MeetingsHelper
  include BbbApi

  # Returns language selection options
  def language_options
    locales = [:ru, :en]
    language_opts = [['<<<< ' + t("language_default") + ' >>>>', "default"]]
    locales.each do |locale|
      language_name = t("language_name", locale: locale)
      language_name = locale.to_s if locale != :en && language_name == 'English'
      language_opts.push([language_name, locale.to_s])
    end
    language_opts.sort
  end

  # Parses markdown for rendering.
  def markdown(text)
    markdown = Redcarpet::Markdown.new(Redcarpet::Render::HTML,
      no_intra_emphasis: true,
      fenced_code_blocks: true,
      disable_indented_code_blocks: true,
      autolink: true,
      tables: true,
      underline: true,
      highlight: true)

    markdown.render(text).html_safe
  end

  # Return all the translations available in the client side through javascript
  def current_translations
    @translations ||= I18n.backend.send(:translations)
    @translations[I18n.locale].with_indifferent_access[:javascript] || {}
  end
    
  def get_country_by_phone(phone)
    parsed_phone = Phonelib.parse(phone)
    return nil unless parsed_phone.present?
    parsed_phone.country
  end
        
  def video_path_for(user:, video:)
    return tutor_video_path(video) if video.user_id == user.id
    pupil_video_path(video)
  end
  
  def button_loader
    "<div class='spinner-border spinner-border-sm' role='status'/>".html_safe
  end
  
  def user_login_url
    return login_path unless personal_page_company.present?
    url = if personal_page_company.school? && 
             personal_page_company.use_simple_login
      school_login_url(subdomain: personal_page&.subdomain)
    else
      login_url(subdomain: personal_page&.subdomain)
    end   
  end  
  
  def inside_market_module?
    params[:controller].start_with?('market/')
  end
  
  def inside_tutor_module?
    params[:controller].start_with?('tutor/')
  end
  
  def inside_pupil_module?
    params[:controller].start_with?('pupil/')
  end
  
  def inside_company_module?
    params[:controller].start_with?('companies/')
  end
  
  def display_price(course, text_size = 16)
    if course.price.zero?
      return content_tag(:span, t('price_free'), class: "tx-#{text_size}")
    end  
    
    if course.discount_price.zero?
      content_tag(:span, 
                  [course.price, '&#8381;'].join(' ').html_safe, 
                  class: "tx-#{text_size}")
    else
      content_tag :div do
        [ content_tag(:span, 
                      [course.discount_price, '&#8381;'].join(' ').html_safe, 
                      class: "mg-r-3 tx-#{text_size}"),
          content_tag(:span, 
                      [course.price, '&#8381;'].join(' ').html_safe, 
                      style: 'text-decoration: line-through;',
                      class: 'text-secondary')
        ].join.html_safe
      end.html_safe
    end    
  end       
end
