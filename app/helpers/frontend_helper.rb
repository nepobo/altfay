module FrontendHelper
  
  def pages_collapsible_menu(pages, page=nil, level=0)
    ul_class = level.zero? ? '' : 'collapse'
    content_tag(:ul, class: "list-group #{ul_class} level#{level}", id: "menu#{level}-#{page.try(:id)}") do
      buffer = ActiveSupport::SafeBuffer.new
      pages.each_with_index do |page, index|
        li_tag = content_tag(:li, class: "list-group-item level#{level}") do
          page_title = page.menu_title.present? ? page.menu_title : page.title
          page_link = content_tag(:a, page_title, href: refinery.url_for(page.url)) 
          collapse_link = content_tag(:a, data: {toggle: "collapse"}, aria: {expanded: "false", controls: "#menu#{level+1}-#{page.try(:id)}"}, href: "#menu#{level+1}-#{page.try(:id)}") do 
            [content_tag(:i, "", class: "fa fa-chevron-down"), content_tag(:i, "", class: "fa fa-chevron-up")].join.html_safe
          end
          li_innner_html = if page.children.any?
            [page_link, collapse_link].join
          else
            page_link
          end
          li_innner_html.html_safe      
        end
        buffer << li_tag
        buffer << pages_collapsible_menu(page.children, page, level+1) if page.children.any?
      end
      buffer
    end  
  end
  
  def footer_content
    page = Refinery::Page.where(title: "footer").first
    return nil unless page
    page.content_for :body
  end
  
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
