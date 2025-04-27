class Invite < ApplicationRecord
  has_secure_token :token

  belongs_to :host
  has_many :guests, dependent: :destroy

  validates :title, presence: true
  validates :title, length: { maximum: 50 }
  validates :start_date, presence: true
  validates :end_date, comparison: { greater_than: :start_date }, allow_nil: true
end
