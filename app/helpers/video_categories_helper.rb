module VideoCategoriesHelper
  
  def nested_categories_dropdown(categories)
    result = []
    categories.map do |category, sub_categories|
      result << [('- ' * category.depth) + category.title, category.id]
      result += nested_categories_dropdown(sub_categories) unless sub_categories.blank?
    end
    result
  end
  
  def video_categories_list(categories, level=0)
    ul_class = level.zero? ? '' : 'collapse'
    content_tag(:ul, class: "list-group #{ul_class}", id: "menu#{level}") do
      buffer = ActiveSupport::SafeBuffer.new
      categories.each_with_index do |(category, sub_categories), index|
        li_tag = content_tag(:li, class: "list-group-item") do
          if sub_categories.any? 
            content_tag(:a, data: {toggle: "collapse"}, aria: {expanded: "false", controls: "#menu#{level+1}"}, href: "#menu#{level+1}") do 
              [content_tag(:i, "", class: "fe fe-plus"), content_tag(:i, "", class: "fe fe-minus")].join.html_safe
            end + category.title 
          else 
            category.title
          end  
        end
        buffer << li_tag
        buffer << video_categories_list(sub_categories, level+1) if sub_categories.present?
      end
      buffer
    end  
  end
end  
