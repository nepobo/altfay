ActiveAdmin.register User::Video do
  belongs_to :user, finder: :find_by_uid
  
  actions :index, :show
  
  index do
    id_column
    column :title
    column :owner
    actions
  end
  
  filter :owner
  filter :category
end
