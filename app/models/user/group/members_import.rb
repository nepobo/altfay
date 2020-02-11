require "csv"

class User::Group::MembersImport < ApplicationRecord
  self.table_name = "user_group_members_imports"
  
  FAKES_PHONES=["89055558145", "79045556280"]
  
  belongs_to :group, class_name: 'User::Group', foreign_key: :group_id
                                             
  mount_uploader :file, UserGroupMembersImportFileUploader
  validates :file, 
         presence: true, 
         file_size: { 
            less_than_or_equal_to: 5.megabytes 
         }
  
  def perform
    failed, added, invitee_phones = [], [], []
    group_members = group.members.joins(:user)
    CSV.parse(file.read).each_with_index do |row, index|
      number = row[0]
      next if FAKES_PHONES.include?(number)
      phone = Phonelib.parse(number)
      unless phone.valid?
        failed << {item: number, message: I18n.t("group_member.import.incorrect_phone_number")}
        next
      end  
      if group_members.where(users: {phone_e164: phone.e164}).any?  
        failed << {item: number, message: I18n.t("group_member.import.in_the_group_already")}
        next
      end
      if (user = User.find_by_phone_e164(phone.e164)).present?
        group.owner.add_subscriber(user)
        group.add_members([user.id])
        added << phone
      else
        #failed << {item: phone.e164, message: "user isn't registered yet"}
        invitee_phones << phone.e164
      end     
    end
    if self.send_invitation && invitee_phones.any? 
      SendGroupInvitationsJob.perform_async(invitee_phones, group) 
    end
    {added: added, failed: failed}  
  end  
  
  def to_param
    id
  end                                                 
end
