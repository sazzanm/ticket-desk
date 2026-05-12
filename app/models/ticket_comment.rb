class TicketComment < ApplicationRecord
  belongs_to :ticket

  validates :body, presence: true
  validates :author, presence: true
end
