class CreateMates < ActiveRecord::Migration[8.0]
  def change
    create_table :mates do |t|
      t.string :First_Name
      t.string :Last_Name
      t.string :Phone
      t.string :IG

      t.timestamps
    end
  end
end
