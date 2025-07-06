class BookInstancesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_book_instance, only: %i[show edit update destroy lending lend]
  before_action :require_admin!, except: %i[index show lending lend]

  def index
    @book_instances = BookInstance.custom_select(params[:filter], current_user)
  end

  def show; end

  def new
    @book_instance = BookInstance.new(purchased_at: Date.today)
  end

  def create
    @book_instance = BookInstance.new(book_instance_params)
    if @book_instance.save
      redirect_to book_instances_path, notice: "Exemplar angelegt."
    else
      render :new
    end
  end

  def edit; end

  def update
    if @book_instance.update(book_instance_params)
      redirect_to book_instances_path, notice: "Exemplar geändert."
    else
      render :edit
    end
  end

  def destroy
    @book_instance.destroy
    redirect_to book_instances_path, notice: "Exemplar gelöscht."
  end

  # GET /book_instances/:id/lending
  def lending
    # @book_instance ist geladen
  end

  # PATCH /book_instances/:id/lend
  def lend
    if @book_instance.update(lending_params)
      redirect_to book_instances_path, notice: "Ausleihe/Reservierung gespeichert."
    else
      render :lending
    end
  end

  private

  def set_book_instance
    @book_instance = BookInstance.find(params[:id])
  end

  def book_instance_params
    params.require(:book_instance)
          .permit(:book_id, :shelfmark, :purchased_at)
  end

  def lending_params
    params.require(:book_instance)
          .permit(:lended_by_id, :reserved_by_id, :checkout_at, :due_at, :returned_at)
  end

  def require_admin!
    redirect_to root_path, alert: "Nur Admins." unless current_user.is_admin?
  end
end
