class CreateAchievements < ActiveRecord::Migration[8.1]
  def change
    create_table :achievements do |t|
      t.string :name
      t.integer :points
      t.text :message
      t.boolean :seen
      t.references :student, null: false, foreign_key: true
      t.integer :teacher_id

      t.timestamps
    end
  end
end
