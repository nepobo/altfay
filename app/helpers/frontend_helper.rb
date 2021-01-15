module FrontendHelper
    
  def personal_page_url(page)
    return "#" unless page && page.subdomain
    protocol = Rails.env.development? ? "http://" : "https://"
    [protocol, page.subdomain, ".#{app_config.host}", "/#{I18n.locale.to_s}"].join
  end
  
  def is_active_occupation?(occupation)
    occupation == @occupation   
  end
  
  def descendants_selected?(occupation)
    [occupation, occupation.children].flatten.include?(@occupation)
  end    
end
