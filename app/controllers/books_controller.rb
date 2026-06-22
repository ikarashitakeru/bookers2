class BooksController < ApplicationController
  before_action :authenticate_user!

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
  end

  def create
    @book = current_user.books.new(book_params)

    if @book.save
      redirect_to book_path(@book), notice: "You have created book successfully."
    else
      @user = current_user
      @books = Book.all
      render :index, status: :unprocessable_entity
    end
  end

  def edit
    @book = Book.find(params[:id])

    if @book.user != current_user
      redirect_to books_path
    end
  end

  def update
    @book = Book.find(params[:id])

    if @book.update(book_params)
      redirect_to book_path(@book), notice: "You have updated book successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    book = Book.find(params[:id])

    if book.user == current_user
      book.destroy
    end

    redirect_to books_path
  end

  private

  def book_params
    params.require(:book).permit(:title, :body)
  end
end