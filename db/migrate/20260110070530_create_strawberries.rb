class CreateStrawberries < ActiveRecord::Migration[7.2]
  def change
    create_table :strawberries do |t|
      t.timestamps
    end
  end
end
