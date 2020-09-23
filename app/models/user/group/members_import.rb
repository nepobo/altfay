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
  
  #TODO change this terrible method
  def perform
    failed, added, invited = [], [], []
    group_members = group.members.joins(:user)
    tutor = group.owner
    CSV.parse(file.read).each_with_index do |row, index|
      number = row[0]
      next if number.blank?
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
      
      user = User.find_by_phone_e164(phone.e164)
      if user  
        if tutor.pupils.where(phone_e164: phone.e164).present?
          group.add_members([user.id])
          added << {item: number, message: ""}
        else
          invitation = tutor.invitations.create(phone: phone,
                                                user_id: user.id,  
                                                group_id: group.id)                            
          invited << {item: number, message: ""}   
        end
        next   
      end
      
      if self.send_invitation
        invitation = InviteUser.new(tutor, {phone: phone, group_id: group.id})
        if invitation.perform
          invited << {item: number, message: ""}
        else 
          failed << {item: number, message: invitation.error_message}
        end
      else
        failed << {item: number, message: I18n.t("group_member.import.user_is_not_registered")}
      end    
    end
    #if self.send_invitation && invitee_phones.any? 
    #  SendGroupInvitationsJob.perform_async(invitee_phones, group) 
    #end
    {added: added, failed: failed, invited: invited}  
  end  
  
  def to_param
    id
  end                                                 
end
