class AddOsusumearenjiToStrawberries < ActiveRecord::Migration[7.2]
  def change
    add_column :strawberries, :osusumearenji, :string
  end
end
