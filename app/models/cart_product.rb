class CartProduct < ApplicationRecord
  belongs_to :cart
  belongs_to :product

  MIN_CARD_PRODUCT_QUANTITY = 1.freeze
  MAX_CARD_PRODUCT_QUANTITY = 10.freeze

  validates :quantity,
    numericality: {
      only_integer: true,
      greater_than_or_equal_to: MIN_CARD_PRODUCT_QUANTITY
    }
end
