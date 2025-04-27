class AddThemeToInvites < ActiveRecord::Migration[8.0]
  def change
    add_column :invites, :theme, :string
  end
end
