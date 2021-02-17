ActiveAdmin.register Shop::Order do  
  actions :index, :show, :destroy
  
  index do
    id_column
    column :number
    column :state
    column :user
    column :completed_at
    column :created_at
    actions do |order|
      item 'Payments', admin_shop_order_shop_payments_path(order), class: "member_link" 
    end
  end
  
  controller do
    defaults finder: :find_by_number
  end
end