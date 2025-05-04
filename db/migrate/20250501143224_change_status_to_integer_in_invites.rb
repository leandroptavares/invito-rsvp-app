class ChangeStatusToIntegerInInvites < ActiveRecord::Migration[8.0]
  def change
    remove_column :invites, :status, :string
    add_column :invites, :status, :integer, default: 0, null: false
  end
end
