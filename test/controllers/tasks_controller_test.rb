require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(email: "test@example.com", password: "password")
    sign_in @user

    @category = Category.create!(title: "Test Category",body: "Test Body", user: @user)
    @task = Task.create!(
      title: "Test Task",
      body: "Some details",
      date: Date.today,
      category: @category
    )
  end

  test "should get index" do
    get user_category_tasks_path(@user, @category)
    assert_response :success
  end

  test "should show task" do
    get user_category_task_path(@user, @category, @task)  # Show specific task under category
    assert_response :success
  end

  test "should get to edit page" do
    get edit_user_category_task_path(@user, @category, @task)  # Edit page for task
    assert_response :success
    assert_select "form"  # Ensure there's a form in the response
  end

  test "should create task" do
    assert_difference("Task.count", 1) do  # Ensure one task is created
      post user_category_tasks_path(@user, @category), params: {
        task: {
          title: "New Task",
          body: "Body text",
          date: Date.today,
        }
      }
    end
    assert_redirected_to user_category_path(@user, @category)  # Redirect to category show page
  end

  test "should destroy task" do
    assert_difference("Task.count", -1) do  # Ensure one task is deleted
      delete user_category_task_path(@user, @category, @task)  # Delete the specific task
    end
      assert_redirected_to user_category_path(@user, @category)  # Redirect to category show page
  end

  test "should update task" do
    updated_title = "Updated Task Title"
    updated_body = "Updated task body details"
    patch user_category_task_path(@user, @category, @task), params: {
        task: {
          title: updated_title,
          body: updated_body
        }
    }
    @task.reload  # Reload the task to get updated data from the database
    assert_equal updated_title, @task.title  # Check if the title has been updated
    assert_equal updated_body, @task.body  # Check if the body has been updated
    assert_redirected_to user_category_path(@user, @category)  # Ensure it redirects to the task show page
  end

end