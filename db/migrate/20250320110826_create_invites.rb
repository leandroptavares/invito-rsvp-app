class CreateInvites < ActiveRecord::Migration[8.0]
  def change
    create_table :invites do |t|
      t.string :title
      t.text :details
      t.date :date
      t.time :time

      t.timestamps
    end
  end
end
