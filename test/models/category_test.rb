require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  setup do
    # Create a user to associate with categories
    @user = User.create!(email: "test@example.com", password: "password")
  end

  test "should not save category without title" do
    category = Category.new(body: "This is a test body", user: @user)
    assert_not category.save, "Saved the category without a title"
  end

  test "should not save category without body" do
    category = Category.new(title: "Test Category", user: @user)
    assert_not category.save, "Saved the category without a body"
  end

  test "should not save category with body less than 5 characters" do
    category = Category.new(title: "Test Category", body: "1234", user: @user)
    assert_not category.save, "Saved the category with a body less than 5 characters"
  end

  test "should save category with title and body" do
    category = Category.new(title: "Test Category", body: "This is a valid body", user: @user)
    assert category.save, "Couldn't save the category with valid title and body"
  end

  test "should not save category without user" do
    category = Category.new(title: "Test Category", body: "This is a valid body")
    assert_not category.save, "Saved the category without a user"
  end

  test "should save category with unique title for different users" do
    user2 = User.create!(email: "test2@example.com", password: "password")
    Category.create!(title: "Unique Title", body: "Body for first category", user: @user)
    category = Category.new(title: "Unique Title", body: "Body for second category", user: user2)
    assert category.save, "Couldn't save the category with a unique title for a different user"
  end
end