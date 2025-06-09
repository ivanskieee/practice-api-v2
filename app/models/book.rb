class Book < ApplicationRecord
  belongs_to :author
  validates :title, :published_at, presence: true
end
