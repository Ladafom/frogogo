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

  def get_discount_in_rub
    discount_value = discount || 0
    total = get_total_price
    discount_in_rub = total * discount_value
    [ discount_in_rub.to_i, MAX_DISCOUNT_IN_RUB ].min
  end

  def get_total_price_with_discount
    discount_value = get_discount_in_rub
    total = get_total_price
    total_with_discount = total - discount_value
    total_with_discount
  end

  def empty!
    cart_products.destroy_all
  end
end
