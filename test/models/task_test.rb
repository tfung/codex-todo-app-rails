require "test_helper"

class TaskTest < ActiveSupport::TestCase
  setup do
    @todo_list = TodoList.create!(title: "Project Work")
  end

  test "requires a title" do
    task = @todo_list.tasks.new(title: "")

    assert_not task.valid?
    assert_includes task.errors[:title], "can't be blank"
  end

  test "requires a title with minimum length" do
    task = @todo_list.tasks.new(title: "A")

    assert_not task.valid?
    assert_includes task.errors[:title], "is too short (minimum is 2 characters)"
  end

  test "requires a todo list" do
    task = Task.new(title: "Detached task")

    assert_not task.valid?
    assert_includes task.errors[:todo_list], "must exist"
  end

  test "defaults priority to medium" do
    task = @todo_list.tasks.create!(title: "Default priority task")

    assert_equal "medium", task.priority
  end

  test "overdue returns true only for incomplete past-due tasks" do
    overdue_task = @todo_list.tasks.create!(title: "Late", due_date: Date.current - 1.day)
    completed_task = @todo_list.tasks.create!(title: "Done", due_date: Date.current - 1.day, completed: true)
    future_task = @todo_list.tasks.create!(title: "Soon", due_date: Date.current + 1.day)

    assert overdue_task.overdue?
    assert_not completed_task.overdue?
    assert_not future_task.overdue?
  end
end
