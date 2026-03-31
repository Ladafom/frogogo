class CreateCartProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :cart_products do |t|
      t.integer :quantity, null: false
      t.belongs_to :cart, foreign_key: true
      t.belongs_to :products, foreign_key: true

      t.timestamps
    end
  end
end
