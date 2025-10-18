class CreateCarriers < ActiveRecord::Migration[8.0]
  def change
    create_table :carriers do |t|
      t.string :name
      t.string :mc
      t.string :dot

      t.timestamps
    end
  end
end
