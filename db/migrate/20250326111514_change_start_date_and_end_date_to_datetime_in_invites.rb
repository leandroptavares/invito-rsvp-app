class ChangeStartDateAndEndDateToDatetimeInInvites < ActiveRecord::Migration[8.0]
  def change
    change_column :invites, :start_date, :datetime
    change_column :invites, :end_date, :datetime
  end
end
