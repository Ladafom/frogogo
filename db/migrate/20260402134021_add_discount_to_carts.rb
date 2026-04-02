class AddDiscountToCarts < ActiveRecord::Migration[8.1]
  def change
    add_column :carts, :discount, :decimal, precision: 3, scale: 2, default: 0.0
  end
end
