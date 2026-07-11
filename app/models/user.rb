class User < ApplicationRecord
  has_secure_password

  has_many :books, dependent: :destroy
  has_many :sessions, dependent: :destroy
  has_many :book_comments, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :active_relationships,
         class_name: "Relationship",
         foreign_key: "follower_id",
         dependent: :destroy

  has_many :followings,
         through: :active_relationships,
         source: :followed

  has_many :passive_relationships,
         class_name: "Relationship",
         foreign_key: "followed_id",
         dependent: :destroy

  has_many :followers,
         through: :passive_relationships,
         source: :follower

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


def follow(user)
  followings << user unless self == user
end

def unfollow(user)
  followings.destroy(user)
end

def following?(user)
  followings.include?(user)
end
end