class UpdateInvitesTable < ActiveRecord::Migration[8.0]
  def change
    add_column :invites, :location, :string
    rename_column :invites, :date, :start_date
    rename_column :invites, :time, :start_time
    add_column :invites, :end_date, :date
    add_column :invites, :end_time, :time
  end
end
