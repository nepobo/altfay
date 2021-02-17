ActiveAdmin.register Shop::Payment do
  belongs_to :shop_order, class_name: 'Shop::Order', finder: :find_by_number
  
  actions :index, :show
end