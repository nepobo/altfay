ActiveAdmin.register User do
  permit_params :room_id, :first_name, :last_name, :username, :email, :social_uid,
                :accepted_terms, :phone_verified, role_ids: [], occupation_ids: []
  
  index do
    id_column
    column :first_name
    column :last_name
    column "phone" do |user|
      user.phone_e164
    end  
    column :email
    column :tutor?
    column :created_at
    actions do |meeting|
      item "Конференции", admin_user_meetings_path(meeting), class: "member_link"
    end
  end
  
  show do
    attributes_table do
      row :first_name
      row :last_name
      row "phone" do |user|
        user.phone_e164
      end  
      row :email
      row :roles do |user|
      	user.roles.collect {|r| r.name.capitalize }.to_sentence
      end
      row :occupation_ids do |user|
        user.occupations.map(&:title).join(', ')
      end  
      row :accepted_terms
      row :phone_verified
      row :created_at
      row :updated_at
    end
  end
  
  filter :phone
  filter :email
  filter :first_name
  filter :last_name
    
  form do |f|
    f.semantic_errors *f.object.errors.keys
    f.inputs do
      f.input :first_name
      f.input :last_name
      f.input :phone
      f.input :email
      f.input :role_ids, as: :check_boxes, collection: Role.all
        #:collection => Role.where.not(name: 'admin'),
      	#:label_method => lambda { |el| t "simple_form.options.user.roles.#{el.name}" }
      f.input :occupation_ids, as: :check_boxes, collection: Occupation.all
      f.input :accepted_terms
      f.input :phone_verified
    end
    f.actions
  end
  
  controller do
    defaults finder: :find_by_uid
  end
end
