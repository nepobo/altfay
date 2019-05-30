Refinery::Pages::MenuPresenter.class_eval do 
  self.css = 'collapse navbar-collapse menu'
  self.list_tag_css = 'nav navbar-nav sf-menu'
  self.selected_css = 'active'
  self.link_tag_css = 'sf-with-ul'
  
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
    link_title = menu_item_children(menu_item).any? ? 
                  [menu_item.title, "<span class='sf-sub-indicator'><i class='fa fa-angle-down'></i></span>"].join(" ").html_safe :
                  menu_item.title 
    if selected_item?(menu_item)
      link_to(link_title, context.refinery.url_for(menu_item.url), class: link_tag_css, id: "current" )
    else 
      link_to(link_title, context.refinery.url_for(menu_item.url), class: link_tag_css )
    end  
  end
end  
