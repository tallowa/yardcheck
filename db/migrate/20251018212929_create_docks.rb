class CreateDocks < ActiveRecord::Migration[8.0]
  def change
    create_table :docks do |t|
      t.references :facility, null: false, foreign_key: true
      t.string :name
      t.string :status

      t.timestamps
    end
  end
end
