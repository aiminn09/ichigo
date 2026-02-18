class AddIchigonohinshuToStrawberries < ActiveRecord::Migration[7.2]
  def change
    add_column :strawberries, :ichigonohinshu, :string
  end
end
