# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Task.delete_all
TodoList.delete_all

lists = [
  {
    title: "Home Reset",
    description: "Recurring chores, errands, and one-off fixes around the house.",
    tasks: [
      { title: "Buy groceries", priority: :high, due_date: Date.current - 1.day, notes: "Milk, eggs, coffee beans" },
      { title: "Fold laundry", priority: :medium, due_date: Date.current + 1.day, notes: "Bedroom basket" },
      { title: "Water plants", priority: :low, due_date: nil, completed: true, notes: "Living room and office" }
    ]
  },
  {
    title: "Work Sprint",
    description: "Short-horizon engineering tasks for the current sprint.",
    tasks: [
      { title: "Review pull requests", priority: :high, due_date: Date.current - 2.days, notes: "Focus on release blockers" },
      { title: "Write API notes", priority: :medium, due_date: Date.current + 2.days, notes: "Capture tradeoffs for the team" },
      { title: "Archive old tickets", priority: :low, due_date: nil, completed: true, notes: "Close resolved backlog items" }
    ]
  },
  {
    title: "Weekend Plan",
    description: "Personal tasks to get through before Monday morning.",
    tasks: [
      { title: "Book dentist appointment", priority: :high, due_date: Date.current - 3.days, notes: "Call the downtown clinic" },
      { title: "Prep meals", priority: :medium, due_date: Date.current + 3.days, notes: "Two lunches and one dinner" },
      { title: "Return library books", priority: :low, due_date: nil, completed: true, notes: "Front desk closes at 5pm" }
    ]
  }
]

lists.each do |list_attributes|
  tasks_attributes = list_attributes.delete(:tasks)
  todo_list = TodoList.create!(list_attributes)

  tasks_attributes.each do |task_attributes|
    todo_list.tasks.create!({ completed: false }.merge(task_attributes))
  end
end

puts "Seeded #{TodoList.count} todo lists and #{Task.count} tasks."
