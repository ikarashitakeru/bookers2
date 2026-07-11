class Book < ApplicationRecord
  belongs_to :user

  has_many :book_comments, dependent: :destroy
  has_many :favorites, dependent: :destroy

  validates :title, presence: true
  validates :body, presence: true, length: { maximum: 200 }

  def favorited_by?(user)
    favorites.exists?(user_id: user.id)
  end

  def self.search_for(word, search_method)
    escaped_word = ActiveRecord::Base.sanitize_sql_like(word)

    case search_method
    when "perfect"
      where(title: word)
    when "forward"
      where("title LIKE ?", "#{escaped_word}%")
    when "backward"
      where("title LIKE ?", "%#{escaped_word}")
    when "partial"
      where("title LIKE ?", "%#{escaped_word}%")
    else
      none
    end
  end
end