ActiveAdmin.register PotentialTutor do
  actions :index, :show, :destroy
  
  index do
    id_column
    column "user" do |record|
      record.user.full_name
    end  
    column "phone" do |record|
      record.user.phone_e164
    end
    column "tutor?" do |record|
      record.user.tutor?
    end  
    column "message" do |record|
      truncate(record.message, length: 50)
    end  
    column :created_at
    actions
  end

end
