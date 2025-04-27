class RemoveStartTimeAndEndTimeFromInvites < ActiveRecord::Migration[8.0]
  def change
    remove_column :invites, :start_time, :time
    remove_column :invites, :end_time, :time
  end
end
