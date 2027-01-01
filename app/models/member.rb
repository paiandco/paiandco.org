class Member < ApplicationRecord
  LINK_FIELDS = %i[website github x linkedin instagram youtube email].freeze

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true

  before_validation :generate_slug, if: -> { slug.blank? && name.present? }

  def to_param
    slug
  end

  def links
    LINK_FIELDS.filter_map do |field|
      url = public_send(field).to_s.strip
      next if url.blank?

      { type: field, url: url }
    end
  end

  private

  def generate_slug
    self.slug = name.parameterize
  end
end
