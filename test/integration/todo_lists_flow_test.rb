require "test_helper"

class TodoListsFlowTest < ActionDispatch::IntegrationTest
  test "root redirects to todo lists index content" do
    get root_path

    assert_response :success
    assert_includes response.body, "Todo Lists"
  end

  test "creates a todo list" do
    assert_difference("TodoList.count", 1) do
      post todo_lists_path, params: {
        todo_list: {
          title: "Home Projects",
          description: "Projects to finish before spring."
        }
      }
    end

    todo_list = TodoList.order(:created_at).last
    assert_redirected_to todo_list_path(todo_list)
    follow_redirect!
    assert_includes response.body, "Home Projects"
  end

  test "re-renders invalid create" do
    assert_no_difference("TodoList.count") do
      post todo_lists_path, params: {
        todo_list: {
          title: "",
          description: "Missing title"
        }
      }
    end

    assert_response :unprocessable_entity
    assert_includes response.body, "prevented this list from being saved"
  end

  test "updates a todo list" do
    todo_list = TodoList.create!(title: "Errands", description: "Old description")

    patch todo_list_path(todo_list), params: {
      todo_list: {
        title: "Updated Errands",
        description: "New description"
      }
    }

    assert_redirected_to todo_list_path(todo_list)
    todo_list.reload
    assert_equal "Updated Errands", todo_list.title
    assert_equal "New description", todo_list.description
  end

  test "re-renders invalid update" do
    todo_list = TodoList.create!(title: "Errands")

    patch todo_list_path(todo_list), params: {
      todo_list: {
        title: "No"
      }
    }

    assert_response :unprocessable_entity
    assert_includes response.body, "prevented this list from being saved"
  end

  test "deletes a todo list and its tasks" do
    todo_list = TodoList.create!(title: "Delete Me")
    todo_list.tasks.create!(title: "Task to delete")

    assert_difference("TodoList.count", -1) do
      assert_difference("Task.count", -1) do
        delete todo_list_path(todo_list)
      end
    end

    assert_redirected_to todo_lists_path
  end

  test "index shows task counts" do
    todo_list = TodoList.create!(title: "Planning", description: "Quarterly work")
    todo_list.tasks.create!(title: "Draft roadmap")
    todo_list.tasks.create!(title: "Approve budget", completed: true)

    get todo_lists_path

    assert_response :success
    assert_includes response.body, "Total tasks: 2"
    assert_includes response.body, "Incomplete tasks: 1"
  end
end
