class User < ApplicationRecord
  has_many :orders, dependent: :destroy

  belongs_to :province, optional: true

  # Devise authentication
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Allow ActiveAdmin to search safe user attributes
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
