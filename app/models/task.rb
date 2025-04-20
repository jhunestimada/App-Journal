class Task < ApplicationRecord
  belongs_to :category

  validates :title, presence: true
  validates :body, presence: true, length: { minimum: 5 }
  validates :date, presence: true
end
