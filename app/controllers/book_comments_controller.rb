class BookCommentsController < ApplicationController
  before_action :require_authentication

  def create
    book = Book.find(params[:book_id])
    comment = current_user.book_comments.new(book_comment_params)
    comment.book_id = book.id

    comment.save
    redirect_back(fallback_location: book_path(book))
  end

  def destroy
    book = Book.find(params[:book_id])
    comment = BookComment.find(params[:id])

    if comment.user == current_user
      comment.destroy
    end

    redirect_back(fallback_location: book_path(book))
  end

  private

  def book_comment_params
    params.require(:book_comment).permit(:comment)
  end
end
