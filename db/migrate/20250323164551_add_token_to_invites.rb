class AddTokenToInvites < ActiveRecord::Migration[8.0]
  def change
    add_column :invites, :token, :string
    add_index :invites, :token, unique: true
  end
end
