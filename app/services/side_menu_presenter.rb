class SideMenuPresenter < Refinery::Pages::MenuPresenter
  self.dom_id        = 'side-menu'
  self.css           = ''
  self.menu_tag      = :div
  self.list_tag      = :ul
  self.list_item_tag = :li
  self.active_css    = :active
  self.selected_css  = :selected
  self.first_css     = :first
  self.last_css      = :last
  self.list_tag_css  = 'list-group list-unstyled'
  self.link_tag_css  = 'list-group-item'

  def render_menu_item_link(menu_item)
    klasses = [link_tag_css]
    klasses.push 'active' if selected_item?(menu_item)
    klass = klasses.join(' ')

    chevron_html = if menu_item_children(menu_item).any?
                     if descendant_item_selected?(menu_item) || selected_item?(menu_item)
                       "<span class='pull-right'><i class='fa fa-chevron-down'></i></span>"
                     else
                       "<span class='pull-right'><i class='fa fa-chevron-right'></i></span>"
                     end
                   end

    link_to context.refinery.url_for(menu_item.url), class: klass do
      """
        <span>#{menu_item.title}</span>
        #{chevron_html}
      """.html_safe
    end
  end

  def render_menu_items(menu_items, depth = nil)
    if menu_items.present?
      css_class = depth.present? ? "list-unstyled list-level-#{depth}" : list_tag_css

      content_tag(list_tag, class: css_class) do
        menu_items.each_with_index.inject(ActiveSupport::SafeBuffer.new) do |buffer, (item, index)|
          buffer << render_menu_item(item, index)
        end
      end
    end
  end

  def render_menu_item(menu_item, index)
    content_tag(list_item_tag, class: menu_item_css(menu_item, index)) do
      buffer = ActiveSupport::SafeBuffer.new
      buffer << render_menu_item_link(menu_item)

      if descendant_item_selected?(menu_item) || selected_item?(menu_item)
        buffer << render_menu_items(menu_item_children(menu_item), menu_item.depth)
      end

      buffer
    end
  end
end
