module VideoCategoriesHelper
  
  def nested_categories_dropdown(categories, use_full_title = false)
    result = []
    categories.map do |category, sub_categories|
      category_title = use_full_title ? category.full_title : ('- ' * category.depth) + category.title
      result << [category_title, category.id]
      result += nested_categories_dropdown(sub_categories, use_full_title) unless sub_categories.blank?
    end
    result
  end
  
  def nested_categories_list(categories, use_full_title = false, parent=nil)
    result = []
    categories.map do |category, sub_categories|
      category_title = use_full_title ? category.full_title : ('- ' * category.depth) + category.title
      result << [category_title, category.id, parent.try(:id)]
      result += nested_categories_list(sub_categories, use_full_title, category) unless sub_categories.blank?
    end
    result
  end
  
  def category_descendants_list(category, allowed_categories)
    result = []
    return [] if category.children.empty?
    category.children.ordered.map do |cat|
      result << cat if allowed_categories.include?(cat)
      result += category_descendants_list(cat, allowed_categories) unless cat.children.blank?
    end
    result
  end
  
  def video_categories_list(categories, category=nil, level=0)
    ul_class = level.zero? ? '' : 'collapse show'
    content_tag(:ul, class: "list-group #{ul_class} level#{level}", id: "menu#{level}-#{category.try(:id)}") do
      buffer = ActiveSupport::SafeBuffer.new
      categories.each_with_index do |(category, sub_categories), index|
        li_tag = content_tag(:li, class: "list-group-item level#{level}") do
          cat_name = if sub_categories.any? 
            content_tag(:a, data: {toggle: "collapse"}, aria: {expanded: "true", controls: "#menu#{level+1}-#{category.try(:id)}"}, href: "#menu#{level+1}-#{category.try(:id)}") do 
              [content_tag(:i, "", class: "fe fe-plus"), content_tag(:i, "", class: "fe fe-minus")].join.html_safe
            end + category.title 
          else 
            category.title
          end
          buttons = content_tag(:div, class: "actions") do 
            [content_tag(:a, I18n.t("edit"), href: edit_dashboard_video_category_path(category), class: "btn btn-secondary btn-sm"),
             content_tag(:a, I18n.t("destroy"), href: dashboard_video_category_path(category), data: { confirm: I18n.t("video_category.destroy_confirm_text"), method: :delete }, class: "btn btn-sm btn-danger")].join.html_safe
          end
          [cat_name, buttons].join.html_safe 
        end
        buffer << li_tag
        buffer << video_categories_list(sub_categories, category, level+1) if sub_categories.present?
      end
      buffer
    end  
  end
end  
