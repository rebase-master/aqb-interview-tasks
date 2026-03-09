class Post < ApplicationRecord
  belongs_to :user

  validates :title, presence: true
  validates_associated :user, presence: true
  enum :status, [ :draft, :published ]
end
