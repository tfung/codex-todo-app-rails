class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :title, null: false
      t.text :notes
      t.date :due_date
      t.boolean :completed, null: false, default: false
      t.integer :priority, null: false, default: 1
      t.references :todo_list, null: false, foreign_key: true

      t.timestamps
    end
  end
end
