class Cart < ApplicationRecord
  has_many :cart_products, dependent: :destroy
  has_many :products, through: :cart_products

  MAX_DISCOUNT_IN_RUB = 1000.freeze
  MAX_DISCOUNT_COEF = 0.6.freeze
  MIN_DISCOUNT_COEF = 0.freeze

  validates :discount,
    numericality: {
      greater_than_or_equal_to: MIN_DISCOUNT_COEF,
      less_than_or_equal_to: MAX_DISCOUNT_COEF
    },
    allow_nil: true

  def total_products_quantity
    cart_products.sum(:quantity)
  end

  def total_price
    cart_products.sum do |cart_product|
      cart_product.quantity * cart_product.product.price
    end
  end

  def get_discount_in_rub(cached_total_price: nil)
    discount_value = discount || 0
    total = cached_total_price || total_price
    discount_in_rub = total * discount_value
    [ discount_in_rub.to_i, MAX_DISCOUNT_IN_RUB ].min
  end

  def total_price_with_discount(cached_total_price: nil)
    discount_value = get_discount_in_rub(cached_total_price: cached_total_price)
    total = cached_total_price || total_price
    total_with_discount = total - discount_value
    total_with_discount
  end

  def empty!
    cart_products.destroy_all
  end
end
