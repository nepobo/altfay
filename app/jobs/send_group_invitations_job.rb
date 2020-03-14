class SendGroupInvitationsJob
  include SuckerPunch::Job

  def perform(invitee_phones, group)
    invitee_phones.each do |phone|
      invitation = Invitation.new(phone: phone, tutor: group.owner, group: group)
      invitation.send_invitation if invitation.save
    end  
  end
end