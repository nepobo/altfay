module VideoCategoriesHelper
  
  def nested_categories_dropdown(categories)
    result = []
    categories.map do |category, sub_categories|
      result << [('- ' * category.depth) + category.title, category.id]
      result += nested_categories_dropdown(sub_categories) unless sub_categories.blank?
    end
    result
  end
  
  def video_categories_list(categories)
    content_tag :ul do
      buffer = ActiveSupport::SafeBuffer.new
      categories.each do |category, sub_categories|
        buffer << content_tag(:li, category.title)
        buffer << video_categories_list(sub_categories) if sub_categories.present?
      end
      buffer
    end  
  end
end  
