# frozen_string_literal: true

require "rails_helper"

describe AccountActivationsController, type: :controller do
  before { allow(Rails.configuration).to receive(:allow_user_signup).and_return(true) }
  before { allow(Rails.configuration).to receive(:enable_email_verification).and_return(true) }

  describe "GET #show" do
    it "redirects to main room if signed in" do
      user = create(:user, provider: "greenlight")
      @request.session[:user_id] = user.id

      get :show, params: { email: user.email }

      expect(response).to redirect_to(user.main_room)
    end

    it "renders the verify view if the user is not signed in and is not verified" do
      user = create(:user, email_verified: false,  provider: "greenlight")

      get :show, params: { email: user.email }

      expect(response).to render_template(:verify)
    end
  end

  describe "GET #edit" do
    it "activates a user if they have the correct activation token" do
      @user = create(:user, email_verified: false, provider: "greenlight")

      get :edit, params: { email: @user.email, token: @user.activation_token }
      @user.reload

      expect(@user.email_verified).to eq(true)
      expect(flash[:success]).to be_present
      expect(response).to redirect_to(root_path)
    end

    it "does not activate a user if they have the correct activation token" do
      @user = create(:user, email_verified: false, provider: "greenlight")

      get :edit, params: { email: @user.email, token: "fake_token" }
      @user.reload

      expect(@user.email_verified).to eq(false)
      expect(flash[:alert]).to be_present
      expect(response).to redirect_to(root_path)
    end

    it "does not allow the user to click the verify link again" do
      @user = create(:user, provider: "greenlight")

      get :edit, params: { email: @user.email, token: @user.activation_token }

      expect(flash[:alert]).to be_present
      expect(response).to redirect_to(root_path)
    end
  end

  describe "GET #resend" do
    it "resends the email to the current user if the resend button is clicked" do
      user = create(:user, email_verified: false, provider: "greenlight")

      expect { get :resend, params: { email: user.email } }.to change { ActionMailer::Base.deliveries.count }.by(1)
      expect(flash[:success]).to be_present
      expect(response).to redirect_to(root_path)
    end

    it "redirects a verified user to the root path" do
      user = create(:user, provider: "greenlight")

      get :resend, params: { email: user.email }

      expect(flash[:alert]).to be_present
      expect(response).to redirect_to(root_path)
    end
  end
end
