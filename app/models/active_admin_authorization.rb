class ActiveAdminAuthorization < ActiveAdmin::AuthorizationAdapter

  def authorized?(action, subject = nil)
    return false unless user.present?
    user.has_role? :admin
  end

end
