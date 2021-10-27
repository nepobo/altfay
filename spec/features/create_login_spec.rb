require 'rails_helper'

RSpec.describe 'Login to Altfay', type: :feature do
  scenario 'valid inputs' do
    visit "http://altfay.local:3000/ru/login"
    fill_in 'user_phone', with: '9128539650'
    fill_in 'session_password', with: 'password'
    click_on "login"
    expect(page).to have_content('Конференции')
  end
end