class Guest < ApplicationRecord
  belongs_to :invite

  enum :status, [ :no, :maybe, :yes ], default: :yes

  validates :name, presence: true, length: { maximum: 50 }
  validates :email, presence: true, uniqueness: { scope: :invite_id }
end
