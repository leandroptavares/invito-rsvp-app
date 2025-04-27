class RenameLocationAndAddLocationAddress < ActiveRecord::Migration[8.0]
  def change
    rename_column :invites, :location, :location_name
    add_column :invites, :location_address, :string
  end
end
