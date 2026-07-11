class BookCommentsController < ApplicationController
  before_action :authenticate_user
  before_action :set_book

  def create
    @book_comment = current_user.book_comments.new(book_comment_params)
    @book_comment.book = @book

    if @book_comment.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_back fallback_location: book_path(@book) }
      end
    else
      respond_to do |format|
        format.turbo_stream do
          render :create, status: :unprocessable_entity
        end

        format.html do
          redirect_back fallback_location: book_path(@book)
        end
      end
    end
  end

  def destroy
    @book_comment = current_user.book_comments.find(params[:id])
    @book_comment.destroy

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_back fallback_location: book_path(@book) }
    end
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end

  def book_comment_params
    params.require(:book_comment).permit(:comment)
  end
end