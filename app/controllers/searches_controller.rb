class SearchesController < ApplicationController
  before_action :authenticate_user

  def search
    @range = params[:range]
    @search_method = params[:search_method]
    @word = params[:word].to_s.strip

    @records =
      if @word.blank?
        @range == "User" ? User.none : Book.none
      elsif @range == "User"
        User.search_for(@word, @search_method)
      else
        Book.search_for(@word, @search_method)
      end
  end
end