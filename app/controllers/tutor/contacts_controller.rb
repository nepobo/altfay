class Tutor::ContactsController < ApplicationController
  before_action :find_contact, except: :index
  
  respond_to :html, :json
      
  def index
    base_scope = current_user.contacts
    @total_contacts = base_scope.size
    @search = params[:search]
    @contacts = if @search.present?
      base_scope.search_by_full_name(@search).ordered
    else
      base_scope.ordered.page(params[:page] || 1).per(24)
    end
  end
  
  def show  
  end
  
  def destroy
    if User::DeleteContact.new(current_user, @contact).perform
      #Notification::Creator.new(user: @contact,
      #                          originator: current_user,
      #                          topic: Notification.topics[:removed_from_tutor_contacts],
      #                          source: current_user)
      #                     .perform      
    end
    redirect_to tutor_contacts_path
  end
  
  def groups_list
    @groups = current_user.groups.ordered
    respond_modal_with @groups
  end
  
  def search_groups
    @groups = current_user.groups.ordered
    @search = params[:search]
    @groups = @groups.with_name(@search) if @search.present?
  end
  
  def add_to_group
    @group = current_user.groups.find params[:group_id]
    @group.add_members([@contact.id])
  end
  
  def delete_from_group
    @group = current_user.groups.find params[:group_id]
    @group.delete_members([@contact.id])
  end
  
  def details
    respond_modal_with @contact
  end     
  
  private 
  
  def find_contact
    @contact = current_user.contacts.find_by_uid params[:id]
  end
end
