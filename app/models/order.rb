class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  def self.ransackable_associations(auth_object = nil)
    [ "order_items", "products", "user" ]
  end

  def self.ransackable_attributes(auth_object = nil)
  [
    "id",
    "user_id",
    "full_name",
    "email",
    "city",
    "province",
    "status",
    "subtotal",
    "tax",
    "total",
    "created_at"
  ]
end

def self.ransackable_attributes(auth_object = nil)
  [
    "id",
    "order_id",
    "product_id",
    "quantity",
    "unit_price",
    "created_at"
  ]
end

def self.ransackable_attributes(auth_object = nil)
  [
    "id",
    "email",
    "full_name",
    "city",
    "province_id",
    "created_at",
    "updated_at"
  ]
end
end
