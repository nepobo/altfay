class User::Pin < ApplicationRecord
  self.table_name = "user_pins"
  
  SMS_DELIVERY_DELAY_IN_MINUTES = 2
  SMS_PIN_EXPIRATION_IN_MINUTES = 5
  
  enum action_type: [ :activate_account, :reset_password, :resend_code ]
  
  belongs_to :user
  
  validates :code, presence: true
  
  def set_action_type(action)
    case action 
    when "activate_account"
      activate_account!
    when "reset_password"
      reset_password!
    when "resend_code"
      resend_code!  
    else 
      activate_account!
    end      
  end  
    
end
