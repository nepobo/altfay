module InvitationsHelper
  
  def status_badge(invitation)
    if invitation.expired?
      content_tag(:span, t('.expired'),  class: 'badge badge-danger')
    else
      content_tag(:span, t('.active'),  class: 'badge badge-success')
    end    
  end
  
end
