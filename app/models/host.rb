class Host < ApplicationRecord
  has_many :invites, dependent: :destroy
  has_many :guests, through: :invites

  validates :name, presence: true, length: { maximum: 50 }
  validates :email, presence: true
end
