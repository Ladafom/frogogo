class Cart < ApplicationRecord
  has_many :cart_products, dependent: :destroy

  def get_total_items
    cart_products.sum(:quantity)
  end

  def get_total_price
    cart_products.includes(:product).sum do |cart_product|
      cart_product.quantity * cart_product.product.price
    end
  end

  def empty!
    cart_products.destroy_all
  end
end
