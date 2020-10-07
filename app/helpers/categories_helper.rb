module CategoriesHelper
  
  def nested_categories_dropdown(categories, use_full_title = false)
    result = []
    categories.map do |category, sub_categories|
      category_title = use_full_title ? category.full_title : ('- ' * category.depth) + category.title
      result << [category_title, category.id]
      result += nested_categories_dropdown(sub_categories, use_full_title) unless sub_categories.blank?
    end
    result
  end
  
  def nested_categories_list(categories:, use_full_title: false, parent: nil)
    result = []
    categories.map do |category, sub_categories|
      category_title = use_full_title ? category.full_title : ('- ' * category.depth) + category.title
      result << [category_title, category.id, parent.try(:id)]
      result += nested_categories_list(categories: sub_categories, use_full_title: use_full_title, parent: category) unless sub_categories.blank?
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
  
  def category_descendants(category)
    return "" if category.descendants.blank?
    list = category_descendants_list(category, category.descendants)
    list.map { |cat| "#{cat.full_title}</br>" }.join.html_safe
  end  
  
  def categories_list(categories, resource="video", category=nil, level=0)
    ul_class = level.zero? ? '' : 'collapse show'
    content_tag(:ul, class: "list-group #{ul_class} level#{level}", id: "menu#{level}-#{category.try(:id)}") do
      buffer = ActiveSupport::SafeBuffer.new
      categories.each_with_index do |(category, sub_categories), index|
        edit_link = resource == "document" ? edit_dashboard_document_category_path(category) : edit_dashboard_video_category_path(category) 
        destroy_link = resource == "document" ? dashboard_document_category_path(category) : dashboard_video_category_path(category)
        li_tag = content_tag(:li, class: "list-group-item level#{level}") do
          cat_name = if sub_categories.any? 
            content_tag(:a, data: {toggle: "collapse"}, aria: {expanded: "true", controls: "#menu#{level+1}-#{category.try(:id)}"}, href: "#menu#{level+1}-#{category.try(:id)}") do 
              content_tag(:i, "", data: {feather: "chevron-down"})
            end + category.title 
          else 
            category.title
          end
          delete_button = button_to(destroy_link, method: :delete, remote: true, class: "btn btn-xs btn-white", form: { "data-confirm" => I18n.t("video_category.destroy_confirm_text"), "data-modal" => true }) do 
            "<i data-feather='trash'></i>".html_safe
          end  
          buttons = content_tag(:div, class: "actions") do 
            [content_tag(:a, "<i data-feather='edit'></i>".html_safe, href: edit_link, class: "btn btn-xs btn-white", data: { modal: true }),
             delete_button].join.html_safe
          end
          [cat_name, buttons].join.html_safe 
        end
        buffer << li_tag
        buffer << categories_list(sub_categories, resource, category, level+1) if sub_categories.present?
      end
      buffer
    end  
  end
  
  def pupil_group_files_return_url(group:, video_category:, document_category:)
    if video_category && video_category.parent
      dashboard_pupil_group_files_path(group, video_category_id: video_category.parent.id) 
    elsif document_category && document_category.parent
      dashboard_pupil_group_files_path(group, document_category_id: document_category.parent.id)    
    else
      dashboard_pupil_group_files_path(group)
    end     
  end  
end  
