class TasksController < ApplicationController
    before_action :set_user_and_category
    
    def index
      @tasks = @category.tasks
    end
  
    def new
      @task = @category.tasks.build
    end
    
    def show
        @task = @category.tasks.find(params[:id])
    end
  
    def create
    puts "PARAMS: #{params.inspect}"  # debug output
      @task = @category.tasks.build(task_params)
      if @task.save
        puts "Saved task: #{@task.inspect}"
        redirect_to user_category_path(@user, @category), notice: "Task created!"
      else
        puts "Failed to save: #{@task.errors.full_messages}"
        render :new, status: :unprocessable_entity
      end
    end

    def edit
        @task = @category.tasks.find(params[:id])
    end
      
    def update
        @task = @category.tasks.find(params[:id])
      
        if @task.update(task_params)
          redirect_to user_category_path(@user, @category), notice: "Task updated!"
        else
          render :edit, status: :unprocessable_entity
        end
    end

    def destroy
    puts "PARAMS: #{params.inspect}"  # debug output
        @task = @category.tasks.find(params[:id])
        
        @task.destroy
        puts "Deleted task: #{@task.inspect}"
        redirect_to user_category_path(@user, @category), notice: "Task deleted!"
    end
  
    private
  
    def set_user_and_category
      @user = current_user
      @category = @user.categories.find(params[:category_id])
    end
  
    def task_params
      params.require(:task).permit(:title, :body, :date, :done)
    end
  end