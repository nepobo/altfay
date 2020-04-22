class Phone
  
  COUNTRIES=[:en, :ru]
  
  attribute_reader :phone
  
  def initialize(phone)
    @phone = Phonelib.parse(phone)
  end
  
  def valid? 
    @phone.valid_for_country?(:en) || @phone.valid_for_country?(:ru)  
  end
  
  def e164
    @phone.e164
  end  
end  