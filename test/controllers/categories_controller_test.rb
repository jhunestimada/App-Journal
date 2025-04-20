require "test_helper"

class CategoriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(email: "test@example.com", password: "password", id:99999)
    sign_in @user

    @category = Category.create!(title: "Test Category",body: "Test Body", user: @user)
  end

  test "should get categories index" do
    get user_categories_path(@user)  # Ensure the correct path is used (nested route)
    assert_response :success
  end

  test "should go create new category page or form" do
    get new_user_category_path(@user)  # Correct path for new category (nested route)
    assert_response :ok
  end

  test "should create a category" do
    post user_categories_path(@user), params: { category: { title: "New Test Category", body: "Test Body" } }
    assert_response :redirect
    follow_redirect!
    assert_response :success  # Optionally check if the redirect goes to the correct page
  end

  test "should get edit page" do
    get edit_user_category_path(@user, @category)  # Correct path for editing a category
    assert_response :ok  # This checks that the edit page is successfully rendered
  end

  test "should update category" do
    patch user_category_path(@user, @category), params: { category: { title: "Updated Title", body: "Updated Body" } }
    assert_redirected_to user_categories_path(@user)  # After update, redirect to the categories index
    @category.reload  # Reload the category to fetch updated data from the database
    assert_equal "Updated Title", @category.title  # Ensure the title has been updated
    assert_equal "Updated Body", @category.body  # Ensure the body has been updated
  end

  test "should delete category" do
    # Ensure category exists before deletion
    assert_difference('Category.count', -1) do
      delete user_category_path(@user, @category)  # Send DELETE request for the category
    end
    
    assert_redirected_to user_categories_path(@user)  # After deletion, redirect to the categories index
    assert_not Category.exists?(@category.id)  # Ensure the category was deleted
  end
  
end

