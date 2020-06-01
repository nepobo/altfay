class Dashboard::Users::ContactsController < DashboardController
  layout "dashboard/contacts"
    
  def index
    contacts = current_user.contacts
    @contact = contacts.first
    @grouped_contacts = contacts.group_by { |c| c.full_name.first }
  end
  
end
