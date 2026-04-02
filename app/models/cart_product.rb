class CartProduct < ApplicationRecord
  belongs_to :cart
  belongs_to :product

  MIN_CARD_PRODUCT_QUANTITY = 1.freeze
  MAX_CARD_PRODUCT_QUANTITY = 10.freeze

  validates :quantity,
    numericality: {
      only_integer: true,
      greater_than_or_equal_to: MIN_CARD_PRODUCT_QUANTITY,
      less_than_or_equal_to: MAX_CARD_PRODUCT_QUANTITY
    }

  def price_with_quantity
    product.price * quantity
  end

  def increase_quantity!
    with_lock do
      unless quantity >= MAX_CARD_PRODUCT_QUANTITY
        self.quantity += 1
        save!
      end
    end
  end

  def decrease_quantity!
    with_lock do
      unless quantity <= MIN_CARD_PRODUCT_QUANTITY
        self.quantity -= 1
        save!
      end
    end
  end
end
