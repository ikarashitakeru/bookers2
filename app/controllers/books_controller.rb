class BooksController < ApplicationController
  before_action :authenticate_user
  before_action :correct_user, only: [:edit, :update, :destroy]

  def index
    @book = Book.new
    @user = current_user
    @books = Book.all
  end

  def new
    @book = Book.new
  end

  def show
    @book = Book.find(params[:id])
    @user = @book.user
    @book_new = Book.new
    @book_comment = BookComment.new
  end

  def create
    @book = current_user.books.new(book_params)

    if @book.save
      flash[:success] = "successfully created"
      redirect_to book_path(@book)
    else
      flash.now[:error] = "error"
      @user = current_user
      @books = Book.all
      render :index, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @book.update(book_params)
      flash[:success] = "successfully updated"
      redirect_to book_path(@book)
    else
      flash.now[:error] = "error"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @book.destroy
    redirect_to books_path
  end

  private

  def book_params
    params.require(:book).permit(:title, :body)
  end

  def correct_user
    @book = Book.find(params[:id])

    unless @book.user == current_user
      redirect_to books_path
    end
  end
end