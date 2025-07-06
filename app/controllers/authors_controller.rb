class AuthorsController < ApplicationController
  before_action :authenticate_user!, except: %i[index show ohne_buch]

  def index
    @filter = params[:filter]
    @authors =
      case @filter
      when "ohne_buch"
        Author.left_joins(:books).where(books: { id: nil })
      else
        Author.all
      end
  end

  def ohne_buch
    index
    render :index
  end

  def show
    @author = Author.find(params[:id])
  end

  def new
    authorize_admin!
    @author = Author.new
  end

  def create
    authorize_admin!
    @author = Author.new(author_params)
    if author.save
      redirect_to authors_path, notice: "Autor:in angelegt."
    else
      render :new
    end
  end

  def edit
    authorize_admin!
    @author = Author.find(params[:id])
  end

  def update
    authorize_admin!
    @author = Author.find(params[:id])
    if author.update(author_params)
      redirect_to author_path(author), notice: "Autor:in aktualisiert."
    else
      render :edit
    end
  end

  def destroy
    authorize_admin!
    Author.find(params[:id]).destroy
    redirect_to authors_path, status: :see_other, notice: "Autor:in gelöscht."
  end

  private

  def authorize_admin!
    redirect_to root_path, alert: "Zugriff verweigert." unless current_user&.is_admin?
  end

  def author_params
    params.require(:author).permit(:given_name, :family_name, :affiliation)
  end
end
