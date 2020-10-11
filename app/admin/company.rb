ActiveAdmin.register Company do
  permit_params :name, :content_page_slug, :user_id, :company_type,
                page_attributes: [:id, :subdomain]
  
  filter :name
  
  index do
    id_column
    column :admin
    column :name
    column :content_page_slug
    column "subdomain" do |company|
      company.page&.subdomain
    end  
    column :created_at
    actions do |company|
      item I18n.t("subject.subjects"), admin_company_company_subjects_path(company), class: "member_link"
    end  
  end
  
  form do |f|
    f.semantic_errors *f.object.errors.keys
    f.inputs do
      f.input :name
      f.input :content_page_slug
      f.input :admin, collection: User.where(company_id: object&.id)
      f.has_many :page, heading: 'Personal page', allow_destroy: false, new_record: true do |p|
        p.input :subdomain
      end
      f.input :company_type 
    end
    f.actions
  end
end  
