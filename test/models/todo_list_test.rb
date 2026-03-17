require "test_helper"

class TodoListTest < ActiveSupport::TestCase
  test "requires a title" do
    todo_list = TodoList.new(title: "", description: "Household work")

    assert_not todo_list.valid?
    assert_includes todo_list.errors[:title], "can't be blank"
  end

  test "requires a title with minimum length" do
    todo_list = TodoList.new(title: "Hi")

    assert_not todo_list.valid?
    assert_includes todo_list.errors[:title], "is too short (minimum is 3 characters)"
  end

  test "requires a unique title" do
    TodoList.create!(title: "Weekend Errands")
    duplicate = TodoList.new(title: "Weekend Errands")

    assert_not duplicate.valid?
    assert_includes duplicate.errors[:title], "has already been taken"
  end

  test "destroying a list destroys its tasks" do
    todo_list = TodoList.create!(title: "Work")
    todo_list.tasks.create!(title: "Ship release")

    assert_difference("Task.count", -1) do
      todo_list.destroy
    end
  end

  test "count helpers reflect task states" do
    todo_list = TodoList.create!(title: "Counts")
    todo_list.tasks.create!(title: "Overdue", due_date: Date.current - 1.day)
    todo_list.tasks.create!(title: "Done", completed: true)
    todo_list.tasks.create!(title: "Upcoming", due_date: Date.current + 2.days)

    assert_equal 2, todo_list.incomplete_tasks_count
    assert_equal 1, todo_list.completed_tasks_count
    assert_equal 1, todo_list.overdue_tasks_count
  end
end
