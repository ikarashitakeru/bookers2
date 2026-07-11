class User < ApplicationRecord
  has_secure_password

  has_many :books, dependent: :destroy
  has_many :sessions, dependent: :destroy
  has_many :book_comments, dependent: :destroy
  has_many :favorites, dependent: :destroy

  has_one_attached :profile_image

  def get_profile_image(width, height)
  if profile_image.attached?
    profile_image
  else
    "sample-author1.jpg"
  end
end

  validates :name,
            presence: true,
            length: { minimum: 2, maximum: 20 },
            uniqueness: true

  validates :email_address,
            presence: true,
            uniqueness: true

  validates :introduction,
            length: { maximum: 50 },
            allow_blank: true
end