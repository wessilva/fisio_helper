class CreateAppointments < ActiveRecord::Migration[8.1]
  def change
    create_table :appointments do |t|
      t.references :client, null: false, foreign_key: true
      t.datetime :appointment_date
      t.decimal :price
      t.boolean :paid

      t.timestamps
    end
  end
end
