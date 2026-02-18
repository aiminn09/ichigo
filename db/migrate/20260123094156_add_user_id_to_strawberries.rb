class AddUserIdToStrawberries < ActiveRecord::Migration[7.2]
  def change
    add_column :strawberries, :user_id, :integer
  end
end
