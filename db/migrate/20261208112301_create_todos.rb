class CreateTodos < ActiveRecord::Migration[7.0]
  def change
    create_table :todos do |t|
      t.string :todo
      t.datetime :due_date

      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
