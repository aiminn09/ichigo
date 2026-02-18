class AddResultTypeToPerfumes < ActiveRecord::Migration[7.2]
  def change
    add_column :perfumes, :result_type, :string
  end
end
