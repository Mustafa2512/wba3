class BooksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_book, only: %i[show edit update destroy]
  before_action :authorize_admin!, except: %i[index show]

  # GET /books
  def index
    if current_user.is_admin?
      @books = Book.all.includes(book_instances: :lended_by)
    else
      @books = Book
        .joins(:book_instances)
        .where(book_instances: { lended_by_id: current_user.id })
        .distinct
        .includes(book_instances: :lended_by)
    end
  end

  # GET /books/:id
  def show
  end

  # GET /books/new
  def new
    @book = Book.new
  end

  # POST /books
  def create
    @book = Book.new(book_params)
    if @book.save
      redirect_to @book, notice: "Buch erfolgreich angelegt."
    else
      render :new
    end
  end

  # GET /books/:id/edit
  def edit
  end

  # PATCH/PUT /books/:id
  def update
    if @book.update(book_params)
      redirect_to @book, notice: "Buch erfolgreich aktualisiert."
    else
      render :edit
    end
  end

  # DELETE /books/:id
  def destroy
    @book.destroy
    redirect_to books_path, status: :see_other, notice: "Buch gelöscht."
  end

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def authorize_admin!
    redirect_to books_path, alert: "Zugriff verweigert." unless current_user.is_admin?
  end

  def book_params
    params.require(:book).permit(
      :title,
      :publisher,
      :pub_year,
      :edition,
      :isbn,
      author_ids: []
    )
  end
end
