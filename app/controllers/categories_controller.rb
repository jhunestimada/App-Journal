class CategoriesController < ApplicationController
  before_action :set_category,:set_user, only: [:show, :edit, :update, :destroy] 
  before_action :authenticate_user!
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  rescue_from ActiveRecord::InvalidForeignKey, with: :invalid_foreign_key


  def index
    @categories = current_user.categories.includes(:tasks)
    # Get all tasks due today from all categories
    @todays_tasks = @categories.map(&:tasks).flatten.select do |task|
      task.date == Date.today
    end
  end

  def new
    @user= current_user
    @category = @user.categories.build
  end

  def show
    @user= current_user
    @category = @user.categories.find(params[:id])
  end

  def edit
    @user= current_user
    @category = @user.categories.find(params[:id])
  end

  def update
    @user= current_user
    @category = @user.categories.find(params[:id])

    if @category.update(category_params)
      redirect_to user_categories_path(@user), notice: "Category updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @user= current_user
    @category = @user.categories.find(params[:id])
    @category.destroy

    redirect_to user_categories_path(@user), notice: "Category deleted."

  end

  def create
    puts "PARAMS: #{params.inspect}"  # debug output

    @user= current_user
    @category = @user.categories.build(category_params)

    if @category.save
      puts "Saved category: #{@category.inspect}"
      redirect_to user_categories_path(@user), notice: "Category Successfully Added"

    else
      puts "Failed to save: #{@category.errors.full_messages}"
      render :new, status: :unprocessable_entity
    end
  end

  private
  def category_params
    params.require(:category).permit(:title, :body)
    
  end

  def set_category
    @category = current_user.categories.find(params[:id])
  end

  def record_not_found
    redirect_to categories_path, alert: "Record does not exist."
  end

  def invalid_foreign_key
    redirect_to categories_path, alert: "Unable to delete category. Still referenced from tasks."
  end

  def set_user
    @user = User.find(params[:user_id])  # Find user by user_id
  end

end
