class AddBankMidToTutorProfiles < ActiveRecord::Migration[5.1]
  def change
    add_column :tutor_profiles, :bank_mid, :string
  end
end
