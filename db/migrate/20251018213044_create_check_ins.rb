class CreateCheckIns < ActiveRecord::Migration[8.0]
  def change
    create_table :check_ins do |t|
      t.references :facility, null: false, foreign_key: true
      t.references :carrier, null: false, foreign_key: true
      t.string :driver_name
      t.string :phone
      t.string :truck_number
      t.string :trailer_number
      t.string :load_number
      t.string :po_number
      t.datetime :appointment_at
      t.integer :status
      t.text :notes
      t.decimal :lat, precision: 10, scale: 6
      t.decimal :lng, precision: 10, scale: 6
      t.datetime :detention_started_at
      t.string :dock_name

      t.timestamps
    end
  end
end
