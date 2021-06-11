require "csv"

class Group::MembersImport < ApplicationRecord
    
  FAKES_EMAILS=['user1@example.com', 'user2@example.com']
  
  belongs_to :group
                                             
  mount_uploader :file, GroupMembersImportFileUploader
  validates :file, 
         presence: true, 
         file_size: { 
            less_than_or_equal_to: 5.megabytes 
         }
  
  def perform
    failed, added, invited = [], [], []
    group_members = group.members.joins(:user)
    tutor = group.owner
    CSV.parse(file.read).each_with_index do |row, index|
      email = row[0]
      next if email.blank?
      next if FAKES_EMAILS.include?(email)
      
      if group_members.where(users: {email: email}).any?  
        failed << {item: email, message: I18n.t('group_member.import.in_the_group_already')}
        next
      end
      
      invitation = Invitation::InvitingByEmail
                   .new(tutor, {email: email, group_id: group.id})
                   
      if invitation.perform
        invited << {item: email}
      else
        failed << {item: email, message: invitation.error_message}
      end                                  
    end
    #if self.send_invitation && invitee_phones.any? 
    #  SendGroupInvitationsJob.perform_async(invitee_phones, group) 
    #end
    {failed: failed, invited: invited}  
  end  
                                                
end
