class RemoveDeviseAndInvitesUsersTables < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :invites, :users
    remove_index :invites, :user_id
    remove_column :invites, :user_id

    drop_table :invites_users

    drop_table :users
  end
end
