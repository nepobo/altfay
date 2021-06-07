ActiveAdmin.register User do
  permit_params :room_id, :first_name, :last_name, :username, :email, :social_uid,
                :accepted_terms, :phone_verified, :company_id, :simple_user,
                :language, :time_zone, :username, 
                role_ids: [], occupation_ids: [], company_subject_ids: [],
                profile_attributes: [:id, :file_storage_limit]
  
  scope :all, default: true
  scope("pupils") { |scope| User.with_role(:pupil) }
  scope("tutors") { |scope| User.with_role(:tutor) }
  scope("phone not verified") { |scope| User.where(phone_verified: false) }
  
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
    actions do |user|
      item "Конференции", admin_user_meetings_path(user), class: "member_link"
      #item "Видео", admin_user_user_videos_path(user), class: "member_link"   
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
      row :username
      row :company
      row :roles do |user|
      	user.roles.collect {|r| r.name.capitalize }.to_sentence
      end
      row :occupation_ids do |user|
        user.occupations.map(&:title).join(', ')
      end  
      row :accepted_terms
      row :phone_verified
      row "Subdomain" do |user|
        user.page&.subdomain || "-"
      end  
      row "Max video file size" do |user|
        user.tutor? ? user.profile.video_size_limit : ""
      end
      row "Groups" do |user|
        user.tutor_groups.pluck(:name).join(", ")
      end    
      row :created_at
      row :updated_at
    end
  end
  
  filter :phone
  filter :email
  filter :first_name
  filter :last_name
  filter  :company
    
  form do |f|
    f.semantic_errors *f.object.errors.keys
    f.inputs do
      f.input :first_name
      f.input :last_name
      f.input :phone
      f.input :email
      f.input :username
      f.input :simple_user
      f.input :accepted_terms
      f.input :phone_verified
      f.input :language
      f.input :time_zone
      f.input :company
      f.input :role_ids, as: :check_boxes, collection: Role.all
      f.has_many :profile, heading: 'Settings', allow_destroy: false, new_record: false do |p|
        p.input :file_storage_limit
      end
      f.input :occupation_ids, as: :check_boxes, collection: Occupation.all
      f.input :company_subject_ids, as: :check_boxes, 
              collection: Company::Subject.where(company_id: object.company_id)
    end
    f.actions
  end
  
  controller do
    defaults finder: :find_by_uid
  end
  
  action_item :make_tutor, only: [:show, :edit] do
    link_to 'Make Tutor', make_tutor_admin_user_path(resource), method: :put  if resource.pupil?
  end
  
  action_item :make_pupil, only: [:show, :edit] do
    link_to 'Make Pupil', make_pupil_admin_user_path(resource), method: :put if resource.tutor?
  end
  
  member_action :make_tutor, method: :put do
    if resource.create_personal_page && 
          resource.create_tutor_profile &&
            resource.remove_role(:pupil) &&
              resource.add_role(:tutor)
      UserMailer.wellcome_tutor_email(resource).deliver_now       
      redirect_to admin_user_path(resource), notice: "Tutor role has been successfully assigned to user"
    else 
      redirect_to admin_user_path(resource), alert: "Unable to assign the tutor role"
    end    
  end
  
  member_action :make_pupil, method: :put do
    if resource.remove_role(:tutor) && resource.add_role(:pupil)
      redirect_to admin_user_path(resource), notice: "Pupil role has been successfully assigned to user"
    else 
      redirect_to admin_user_path(resource), alert: "Unable to assign the pupil role"
    end    
  end
end
