class AddDiagnosisTypeToStrawberries < ActiveRecord::Migration[7.2]
  def change
    add_column :strawberries, :diagnosis_type, :string
  end
end
