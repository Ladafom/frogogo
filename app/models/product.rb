class Product < ApplicationRecord
  has_many :cart_products
  has_one_attached :image

  MAX_PRODUCT_NAME_SYMB = 255.freeze
  MIN_PRODUCT_NAME_SYMB = 3.freeze
  MIN_PRODUCT_PRICE = 0.freeze

  validates :name,
    presence: :true,
    length: { minimum: MIN_PRODUCT_NAME_SYMB, maximum: MAX_PRODUCT_NAME_SYMB }
  validates :price,
    presence: :true,
    numericality: { greater_than: MIN_PRODUCT_PRICE }
end
