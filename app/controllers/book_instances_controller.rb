class BookInstancesController < ApplicationController
  before_action :set_book_instance, only: %i[show edit update destroy lending update_lending]

  # GET /book_instances
  def index
    @book_instances = BookInstance.all
  end

  # GET /book_instances/1
  def show
  end

  # GET /book_instances/new
  def new
    @book_instance = BookInstance.new
  end

  # GET /book_instances/1/edit
  def edit
  end

  # POST /book_instances
  def create
    @book_instance = BookInstance.new(book_instance_params)

    respond_to do |format|
      if @book_instance.save
        format.html { redirect_to @book_instance, notice: "Book instance was successfully created." }
        format.json { render :show, status: :created, location: @book_instance }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @book_instance.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /book_instances/1
  def update
    respond_to do |format|
      if @book_instance.update(book_instance_params)
        format.html { redirect_to @book_instance, notice: "Book instance was successfully updated." }
        format.json { render :show, status: :ok, location: @book_instance }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @book_instance.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /book_instances/1
  def destroy
    @book_instance.destroy!
    respond_to do |format|
      format.html { redirect_to book_instances_path, notice: "Book instance was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  # GET /book_instances/:id/lending
  def lending
  end

  # PATCH /book_instances/:id/update_lending
  def update_lending
    if @book_instance.update(book_instance_params)
      redirect_to @book_instance, notice: "Lending information was successfully updated."
    else
      render :lending, status: :unprocessable_entity
    end
  end

  private

    def set_book_instance
      @book_instance = BookInstance.find(params[:id])
    end

    def book_instance_params
      params.require(:book_instance).permit(
        :book_id, :shelfmark, :purchased_at,
        :lended_by_id, :reserved_by_id, :checkout_at, :due_at, :returned_at
      )
    end
end
