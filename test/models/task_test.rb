require "test_helper"

class TaskTest < ActiveSupport::TestCase
  setup do
    # Create a user and category to associate with tasks
    @user = User.create!(email: "test@example.com", password: "password")
    @category = Category.create!(title: "Test Category", body: "Valid body", user: @user)
  end

  test "should not save task without title" do
    task = Task.new(body: "This is a valid body", date: Date.today, category: @category)
    assert_not task.save, "Saved the task without a title"
  end

  test "should not save task without body" do
    task = Task.new(title: "Test Task", date: Date.today, category: @category)
    assert_not task.save, "Saved the task without a body"
  end

  test "should not save task with body less than 5 characters" do
    task = Task.new(title: "Test Task", body: "1234", date: Date.today, category: @category)
    assert_not task.save, "Saved the task with a body less than 5 characters"
  end

  test "should not save task without date" do
    task = Task.new(title: "Test Task", body: "This is a valid body", category: @category)
    assert_not task.save, "Saved the task without a date"
  end

  test "should save task with valid attributes" do
    task = Task.new(title: "Valid Task", body: "This is a valid body", date: Date.today, category: @category)
    assert task.save, "Couldn't save the task with valid title, body, and date"
  end
end