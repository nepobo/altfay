require 'number_generator'

module Shop
  class Order < ApplicationRecord
    extend FriendlyId
    friendly_id :number, slug_column: :number, use: :slugged
    
    include NumberGenerator.new(prefix: 'R')
    
    enum state: { checkout: 0, completed: 1 }
    
    belongs_to :user, required: false
    has_one :line_item, class_name: 'Shop::LineItem',
                        foreign_key: :order_id,
                        dependent: :destroy
    has_many :payments, class_name: 'Shop::Payment',
                        foreign_key: :order_id,
                        dependent: :destroy 
                        
    validates :number, presence: true,
                       length: { maximum: 32, allow_blank: true }, 
                       uniqueness: { allow_blank: true }                                         
    
    alias_method :shop_payments, :payments
    
    def total
      line_item&.total_price || 0
    end
    
    def total_s
      in_penny = total.to_i.to_s + '00'
      rsize = in_penny.size >= 12 ? 0 : (12 - in_penny.size) 
      rsize.times do 
        in_penny.prepend('0')
      end
      in_penny
    end
    
    def signature
      str = [ app_config.payment_signature_password,
              content_author.profile.bank_mid,
              app_config.bank_aid,
              self.number,
              total_s,
              '643'
            ].join 
      Base64.encode64( [Digest::SHA2.hexdigest(str)].pack("H*") )
    end
    
    def generate_license
      course = line_item.content

      license = user.course_licenses.new(course_id: course.id, 
                                         order_id: self.id)
      
      if course.expiry_period.present? && course.expiry_period > 0                                   
        license.expires_at = Time.current + course.expiry_period.months                                   
      end
      
      license.save  
    end
    
    def complete!
      generate_license && 
      completed! && 
      update_attributes(completed_at: Time.zone.now)
    end  
    
    private
    
    def content_author
      line_item.content.user
    end  
    
  end
end    