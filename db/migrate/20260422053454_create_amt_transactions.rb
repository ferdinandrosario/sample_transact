class CreateAmtTransactions < ActiveRecord::Migration[8.1]
  def change
    create_table :amt_transactions do |t|
      t.text :description
      t.decimal :amount
      t.string :category
      t.string :status

      t.timestamps
    end
  end
end