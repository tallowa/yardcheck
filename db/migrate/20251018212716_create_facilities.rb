class CreateFacilities < ActiveRecord::Migration[8.0]
  def change
    create_table :facilities do |t|
      t.string :name
      t.string :address
      t.string :line2
      t.string :city
      t.string :state
      t.string :zip
      t.decimal :lat, precision: 10, scale: 6
      t.decimal :lng, precision: 10, scale: 6
      t.integer :geofence_radius_m
      t.string :checkin_code
      t.string :timezone

      t.timestamps
    end
    add_index :facilities, :checkin_code
  end
end
