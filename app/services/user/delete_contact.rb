class User::DeleteContact 
  
  attr_reader :user, :contact
  
  def initialize(user, contact)
    @user = user
    @contact = contact
  end
  
  def perform
    return false unless user && contact
    result = if user.pupil? && 
       (subscription = user.tutor_subscriptions.where(tutor_id: contact.id).first)
       subscription.destroy
       subscription.destroyed?
    elsif user.tutor? && (subscription = find_correct_subscription)
       subscription.destroy
       subscription.destroyed?    
    else 
      false
    end
    result
  end
  
  private 
  
  def find_correct_subscription
    subscription = user.pupil_subscriptions.where(user_id: contact.id).first
    return subscription if subscription
    user.tutor_subscriptions.where(tutor_id: contact.id).first
  end  
  
end  
