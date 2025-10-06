class RecipesController < ApplicationController
  before_action :authenticate_user!, only: [:new, :edit, :create, :update, :destroy, :toggle_favorite]
  before_action :set_recipe, only: [:show, :edit, :update, :destroy, :toggle_favorite]
  before_action :authorize_user!, only: [:edit, :update, :destroy]

  def toggle_favorite
    if current_user.favorite_recipes.include?(@recipe)
      current_user.favorite_recipes.destroy(@recipe)
      flash[:notice] = I18n.t('recipes.favorite.removed', default: 'Recipe removed from favorites.')
    else
      current_user.favorite_recipes << @recipe
      flash[:notice] = I18n.t('recipes.favorite.added', default: 'Recipe added to favorites.')
    end
    redirect_to @recipe
  end

  # GET /recipes or /recipes.json
  def index
    @q = Recipe.ransack(params[:q])
    # include user to avoid N+1 when rendering recipe owner info
    @recipes = @q.result(distinct: true).includes(:user)
  end


  # GET /recipes/1 or /recipes/1.json
  def show
  end

  # GET /recipes/new
  def new
    @recipe = current_user.recipes.build
  end

  # GET /recipes/1/edit
  def edit
    # Authorization handled in before_action :authorize_user!
  end

  # POST /recipes or /recipes.json
  def create
    @recipe = current_user.recipes.build(recipe_params)

    if @recipe.save
      redirect_to @recipe, notice: I18n.t('recipes.created', default: 'Recipe was successfully created.')
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /recipes/1 or /recipes/1.json
  def update
    # Authorization handled by before_action :authorize_user!
    if @recipe.update(recipe_params)
      redirect_to @recipe, notice: I18n.t('recipes.updated', default: 'Recipe was successfully updated.')
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /recipes/1 or /recipes/1.json
  def destroy
    # Authorization handled by before_action :authorize_user!
    @recipe.destroy
    redirect_to recipes_url, notice: I18n.t('recipes.destroyed', default: 'Recipe was successfully destroyed.')
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_recipe
    @recipe = Recipe.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def recipe_params
    # Do not permit user_id; use current_user to set ownership.
    # Permit tag_list for acts-as-taggable-on mass assignment.
    params.require(:recipe).permit(:title, :ingredients, :instructions, :tag_list)
  end

  def authorize_user!
    unless current_user == @recipe.user
      redirect_to @recipe, alert: I18n.t('recipes.unauthorized', default: 'No tienes permiso para editar esta receta.')
    end
  end
end
