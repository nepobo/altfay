require "csv"

class ImportGroupMembers

  def initialize(group, file)
    @group = group 
    @file = file
    @members = @group.members.joins(:user)
  end

  def perform
    failed, added = [], []
    CSV.parse(file.read).each_with_index do |row, index|
      next if index.zero? # skip first row
      logger.error row
      phone = row[0]
      if @members.where(users: {phone_e164: phone}).any?  
        #failed << {item: phone, message: "in the group already"}
        added << phone
        next
      end
      if (user = User.find_by_phone_e164(phone)).present?
        @group.add_members(user.id)
        added << phone
      else
        failed << {item: phone, message: "user isn't registered yet"}
      end     
    end
    {added: added, failed: failed}  
  end
end
