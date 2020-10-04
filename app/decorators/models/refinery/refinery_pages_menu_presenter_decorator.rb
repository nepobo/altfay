Refinery::Pages::MenuPresenter.class_eval do 
  self.css = 'collapse navbar-collapse menu'
  self.list_tag_css = 'nav navbar-nav sf-menu'
  self.selected_css = 'active'
  self.link_tag_css = 'sf-with-ul'
  
  def initialize(collection, context, subdomain=nil)
    @collection = collection
    @context = context
    @subdomain = subdomain
  end  
  
  def render_menu_items(menu_items, depth=nil)
    if menu_items.present?
      css_class = depth.present? ? "" : list_tag_css
      content_tag(list_tag, :class => css_class) do
        menu_items.each_with_index.inject(ActiveSupport::SafeBuffer.new) do |buffer, (item, index)|
          buffer << render_menu_item(item, index)
        end
      end
    end
  end
  
  def render_menu_item(menu_item, index)
    content_tag(list_item_tag, :class => menu_item_css(menu_item, index)) do
      buffer = ActiveSupport::SafeBuffer.new
      buffer << render_menu_item_link(menu_item)
      buffer << render_menu_items(menu_item_children(menu_item), menu_item.depth)
      buffer
    end
  end
  
  def menu_item_css(menu_item, index)
    css = []
    css << active_css if descendant_item_selected?(menu_item)
    css << selected_css if selected_item?(menu_item)
    #css << first_css if index == 0
    #css << last_css if index == menu_item.shown_siblings.length
    css.reject(&:blank?).presence
  end
  
  def render_menu_item_link(menu_item)
    link_title = menu_item.title.html_safe
    link_url = menu_item.url
    link_url[:only_path] = false if link_url.is_a?(Hash) && @subdomain.present?
    if selected_item?(menu_item)
      link_to(link_title, context.refinery.url_for(link_url), id: "current" )
    else 
      link_to(link_title, context.refinery.url_for(link_url))
    end  
  end
end  
