class ChangeSeenDefaultToFalse < ActiveRecord::Migration[8.1]
  def change
    change_column_default :achievements, :seen, false
  end
end
