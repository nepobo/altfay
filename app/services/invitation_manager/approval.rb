module InvitationManager
  class Approval

    def initialize(user, invitation)
      @user = user
      @invitation = invitation
    end

    def perform
      return true if @invitation.approved?
      return false if @invitation.expired?

      ActiveRecord::Base.transaction do
        if @invitation.company.present?
          @user.update_attributes!(company_id: @invitation.company_id)
        else
          @invitation.tutor.add_subscriber(@user)
        end

        @invitation.group.add_members([@user.id]) unless @invitation.group.blank?

        if @invitation.invite_by_link?
          @invitation.invitation_users.create!(user: @user)
        else
          @invitation.update_attributes!(approved_at: Time.current,
                                         user_id: @user.id)
        end
        true
      rescue => e
        false
      end
    end

  end
end