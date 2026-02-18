class AddTukurikataToStrawberries < ActiveRecord::Migration[7.2]
  def change
    add_column :strawberries, :tukurikata, :text
  end
end
