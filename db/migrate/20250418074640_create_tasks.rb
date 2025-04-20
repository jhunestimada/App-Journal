class CreateTasks < ActiveRecord::Migration[7.2]
  def change
    create_table :tasks do |t|
      t.string :commenter
      t.text :body
      t.datetime :date
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
