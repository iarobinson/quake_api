class CreateEarthquakeReports < ActiveRecord::Migration[7.2]
  def change
    create_table :earthquake_reports do |t|
      t.string :name
      t.float :magnitude

      t.timestamps
    end
  end
end
