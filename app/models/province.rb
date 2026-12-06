class Province < ApplicationRecord
  has_many :users

  validates :name, presence: true
  validates :code, presence: true, uniqueness: true
  validates :tax_rate, presence: true,
                       numericality: { greater_than_or_equal_to: 0 }

  # Attributes that ActiveAdmin can search.
  def self.ransackable_attributes(auth_object = nil)
    %w[id name code tax_rate created_at updated_at]
  end

  # Do not expose customer associations to admin searches.
  def self.ransackable_associations(auth_object = nil)
    []
  end
end
