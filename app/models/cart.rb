class Cart < ApplicationRecord
  has_many :cart_products, dependent: :destroy

  MAX_DISCOUNT_IN_RUB = 1000.freeze
  MAX_DISCOUNT_COEF = 0.6.freeze
  MIN_DISCOUNT_COEF = 0.freeze

  validates :discount,
    numericality: {
      greater_than_or_equal_to: MIN_DISCOUNT_COEF,
      less_than_or_equal_to: MAX_DISCOUNT_COEF
    },
    allow_nil: true

  def get_total_items
    cart_products.sum(:quantity)
  end

  def get_total_price
    cart_products.includes(:product).sum do |cart_product|
      cart_product.quantity * cart_product.product.price
    end
  end

  def get_total_price_with_discount
    total = get_total_price
    discount_value = discount || 0
    discount_in_rub = total * discount_value
    if discount_in_rub > MAX_DISCOUNT_IN_RUB
      total_with_discount = total - MAX_DISCOUNT_IN_RUB
    else
      total_with_discount = total - total * discount
    end
    total_with_discount
  end

  def empty!
    cart_products.destroy_all
  end
end
