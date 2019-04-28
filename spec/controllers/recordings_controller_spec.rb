# frozen_string_literal: true

require "rails_helper"

describe RecordingsController, type: :controller do
  before do
    @user = create(:user)
    @room = @user.main_room
    @secondary_user = create(:user)
  end

  context "POST #update_recording" do
    it "updates the recordings details" do
      @request.session[:user_id] = @user.uid

      post :update_recording, params: { meetingID: @room.bbb_id, record_id: Faker::IDNumber.valid, state: "public" }

      expect(response).to have_http_status(302)
    end

    it "redirects to root if not the room owner" do
      @request.session[:user_id] = @secondary_user.uid

      post :update_recording, params: { meetingID: @room.bbb_id, record_id: Faker::IDNumber.valid, state: "public" }

      expect(response).to redirect_to(root_path)
    end
  end

  context "DELETE #delete_recording" do
    it "deletes the recording" do
      @request.session[:user_id] = @user.uid

      post :delete_recording, params: { meetingID: @room.bbb_id, record_id: Faker::IDNumber.valid, state: "public" }

      expect(response).to have_http_status(302)
    end

    it "redirects to root if not the room owner" do
      @request.session[:user_id] = @secondary_user.uid

      post :delete_recording, params: { meetingID: @room.bbb_id, record_id: Faker::IDNumber.valid, state: "public" }

      expect(response).to redirect_to(root_path)
    end
  end
end
