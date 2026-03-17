require "test_helper"

class TasksFlowTest < ActionDispatch::IntegrationTest
  setup do
    @todo_list = TodoList.create!(title: "Sprint Work", description: "Current sprint")
  end

  test "creates a task and redirects to the list page" do
    assert_difference("Task.count", 1) do
      post todo_list_tasks_path(@todo_list), params: {
        task: {
          title: "Ship dashboard",
          notes: "Coordinate with design",
          due_date: Date.current + 2.days,
          priority: "high"
        }
      }
    end

    assert_redirected_to todo_list_path(@todo_list)
    follow_redirect!
    assert_includes response.body, "Ship dashboard"
  end

  test "re-renders invalid task create" do
    assert_no_difference("Task.count") do
      post todo_list_tasks_path(@todo_list), params: {
        task: {
          title: "",
          priority: "medium"
        }
      }
    end

    assert_response :unprocessable_entity
    assert_includes response.body, "prevented this task from being saved"
  end

  test "updates a task" do
    task = @todo_list.tasks.create!(title: "Draft email", priority: :low)

    patch todo_list_task_path(@todo_list, task), params: {
      task: {
        title: "Draft release email",
        priority: "medium",
        completed: "1"
      }
    }

    assert_redirected_to todo_list_path(@todo_list)
    task.reload
    assert_equal "Draft release email", task.title
    assert task.completed?
  end

  test "re-renders invalid task update" do
    task = @todo_list.tasks.create!(title: "Draft email")

    patch todo_list_task_path(@todo_list, task), params: {
      task: {
        title: "X"
      }
    }

    assert_response :unprocessable_entity
    assert_includes response.body, "prevented this task from being saved"
  end

  test "deletes a task" do
    task = @todo_list.tasks.create!(title: "Delete me")

    assert_difference("Task.count", -1) do
      delete todo_list_task_path(@todo_list, task)
    end

    assert_redirected_to todo_list_path(@todo_list)
  end

  test "toggle moves a task between active and completed states" do
    task = @todo_list.tasks.create!(title: "Flip me")

    patch toggle_todo_list_task_path(@todo_list, task)
    assert_redirected_to todo_list_path(@todo_list)
    assert task.reload.completed?

    patch toggle_todo_list_task_path(@todo_list, task)
    assert_not task.reload.completed?
  end

  test "show sorts active tasks before completed tasks and orders active by due date" do
    completed = @todo_list.tasks.create!(title: "Zulu completed", completed: true, due_date: Date.current - 4.days)
    overdue = @todo_list.tasks.create!(title: "Alpha overdue", due_date: Date.current - 2.days)
    upcoming = @todo_list.tasks.create!(title: "Bravo upcoming", due_date: Date.current + 1.day)
    no_due_date = @todo_list.tasks.create!(title: "Charlie no due date")

    get todo_list_path(@todo_list)

    assert_response :success
    body = response.body
    assert body.index("Alpha overdue") < body.index("Bravo upcoming")
    assert body.index("Bravo upcoming") < body.index("Charlie no due date")
    assert body.index("Charlie no due date") < body.index("Zulu completed")
    assert_includes body, completed.title
  end

  test "show marks only incomplete past-due tasks as overdue" do
    @todo_list.tasks.create!(title: "Late active", due_date: Date.current - 1.day)
    @todo_list.tasks.create!(title: "Late complete", due_date: Date.current - 1.day, completed: true)
    @todo_list.tasks.create!(title: "Future task", due_date: Date.current + 1.day)

    get todo_list_path(@todo_list)

    assert_response :success
    assert_equal 1, response.body.scan(">Overdue<").length
  end
end
