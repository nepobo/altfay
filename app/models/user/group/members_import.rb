require "csv"

class User::Group::MembersImport < ApplicationRecord
  self.table_name = "user_group_members_imports"
  
  belongs_to :group, class_name: 'User::Group', foreign_key: :group_id
                                             
  mount_uploader :file, UserGroupMembersImportFileUploader
  validates :file, 
         presence: true, 
         file_size: { 
            less_than_or_equal_to: 5.megabytes 
         }
  
  def perform
    failed, added = [], []
    group_members = group.members.joins(:user)
    CSV.parse(file.read).each_with_index do |row, index|
      #next if index.zero? # skip first row
      phone = Phonelib.parse(row[0])
      unless phone.valid?
        failed << {item: phone.e164, message: "incorrect phone number"}
        next
      end  
      if group_members.where(users: {phone_e164: phone.e164}).any?  
        failed << {item: phone.e164, message: "in the group already"}
        next
      end
      if (user = User.find_by_phone_e164(phone.e164)).present?
        group.owner.add_subscriber(user)
        group.add_members([user.id])
        added << phone
      else
        failed << {item: phone.e164, message: "user isn't registered yet"}
      end     
    end
    {added: added, failed: failed}  
  end  
  
  def to_param
    id
  end                                                 
end
