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
end  
