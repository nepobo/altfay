class User::DeleteContact 
  
  attr_reader :user, :contact
  
  def initialize(user, contact)
    @user = user
    @contact = contact
  end
  
  def perform
    return false unless user && contact
    result = if user.tutor? && 
       (subscription = user.pupil_subscriptions.where(user_id: contact.id).first)
       subscription.destroy
       subscription.destroyed?
    elsif user.pupil? && 
       (subscription = user.tutor_subscriptions.where(tutor_id: contact.id).first)
       subscription.destroy
       subscription.destroyed?     
    else 
      false
    end
    result
  end  
  
end  
