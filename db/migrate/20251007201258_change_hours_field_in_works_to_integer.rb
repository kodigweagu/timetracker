class ChangeHoursFieldInWorksToInteger < ActiveRecord::Migration[8.0]
  def up
    add_column :works, :hours_int, :integer
    execute <<-SQL
      UPDATE works
      SET hours_int = ROUND(hours);
    SQL
    remove_column :works, :hours
    rename_column :works, :hours_int, :hours
  end

  def down
    add_column :works, :hours_decimal, :decimal
    execute <<-SQL
      UPDATE works
      SET hours_decimal = hours;
    SQL
    remove_column :works, :hours
    rename_column :works, :hours_decimal, :hours
  end
end