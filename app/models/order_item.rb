class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  validates :quantity, presence: true,
                       numericality: { greater_than: 0, only_integer: true }

  validates :unit_price, presence: true,
                         numericality: { greater_than_or_equal_to: 0 }

  # Allow ActiveAdmin to search order item attributes
  def self.ransackable_attributes(auth_object = nil)
    [
      "id",
      "order_id",
      "product_id",
      "quantity",
      "unit_price",
      "created_at",
      "updated_at"
    ]
  end
end
