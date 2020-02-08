require "csv"

class ImportGroupMembers

  def initialize(group, file)
    @group = group 
    @file = file
    @members = @group.members.joins(:user)
  end

  def perform
    failed, added = [], []
    CSV.parse(@file.read).each_with_index do |row, index|
      #next if index.zero? # skip first row
      phone = Phonelib.parse(row[0])
      unless phone.valid?
        failed << {item: phone, message: "incorrect phone number"}
        next
      end  
      if @members.where(users: {phone_e164: phone.e164}).any?  
        failed << {item: phone, message: "in the group already"}
        next
      end
      if (user = User.find_by_phone_e164(phone.e164)).present?
        @group.owner.add_subscriber(user)
        @group.add_members([user.id])
        added << phone
      else
        failed << {item: phone, message: "user isn't registered yet"}
      end     
    end
    {added: added, failed: failed}  
  end
end
