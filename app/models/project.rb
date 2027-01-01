class Project < ApplicationRecord
  validates :name, presence: true

  scope :featured, -> { where(featured: true) }
end
