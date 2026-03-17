# Rails Practice Project: Todo App

This project is a small but realistic Rails application designed to
practice:

-   Ruby syntax
-   Rails conventions
-   CRUD operations
-   Model associations
-   Validations
-   Nested resources
-   Basic business logic

------------------------------------------------------------------------

# Core Goal

Build a **Todo List application** where a user can create lists and
manage tasks inside each list.

Users should be able to:

-   create a todo list
-   rename a todo list
-   delete a todo list
-   view all todo lists
-   open a todo list and manage its tasks

Inside each todo list, the user should be able to:

-   add a task
-   edit a task
-   mark a task as complete or incomplete
-   delete a task
-   see overdue tasks clearly

------------------------------------------------------------------------

# Data Model

## TodoList

Fields:

-   `title` --- string (required)
-   `description` --- text (optional)

Rules:

-   title must be present
-   title must be at least 3 characters
-   title should be unique

------------------------------------------------------------------------

## Task

Fields:

-   `title` --- string (required)
-   `notes` --- text (optional)
-   `due_date` --- date (optional)
-   `completed` --- boolean (default: false)
-   `priority` --- enum or integer
-   `todo_list_id` --- foreign key

Rules:

-   title must be present
-   title must be at least 2 characters
-   must belong to a todo list
-   priority should be one of:
    -   low
    -   medium
    -   high

------------------------------------------------------------------------

# Pages and Routes

## Todo Lists

### Index

Route:

GET /todo_lists

Shows:

-   all todo lists
-   count of incomplete tasks for each list
-   button or link to create a new list

------------------------------------------------------------------------

### New

Route:

GET /todo_lists/new

Shows a form to create a new list.

------------------------------------------------------------------------

### Create

Route:

POST /todo_lists

Behavior:

-   On success: redirect to the list show page
-   On failure: re-render form with validation errors

------------------------------------------------------------------------

### Show

Route:

GET /todo_lists/:id

Shows:

-   list title
-   list description
-   all tasks in that list
-   incomplete tasks first
-   completed tasks below
-   overdue tasks visually indicated

Also includes:

-   button to add a task
-   edit list action
-   delete list action

------------------------------------------------------------------------

### Edit

Route:

GET /todo_lists/:id/edit

------------------------------------------------------------------------

### Update

Route:

PATCH /todo_lists/:id

------------------------------------------------------------------------

### Delete

Route:

DELETE /todo_lists/:id

Behavior:

-   deleting a list deletes all its tasks

------------------------------------------------------------------------

# Tasks

Tasks should be nested under todo lists.

### New Task

GET /todo_lists/:todo_list_id/tasks/new

### Create Task

POST /todo_lists/:todo_list_id/tasks

Behavior:

-   redirect back to the todo list page after creation

### Edit Task

GET /todo_lists/:todo_list_id/tasks/:id/edit

### Update Task

PATCH /todo_lists/:todo_list_id/tasks/:id

### Delete Task

DELETE /todo_lists/:todo_list_id/tasks/:id

### Toggle Completion

Possible route:

PATCH /todo_lists/:todo_list_id/tasks/:id/toggle

Behavior:

-   toggles completed status
-   completed tasks become active again if toggled back

------------------------------------------------------------------------

# UI Requirements

Keep the UI simple. Server-rendered ERB templates are enough.

## Todo List Index Page

For each list show:

-   title
-   short description preview
-   number of total tasks
-   number of incomplete tasks
-   link to open the list

## Todo List Show Page

Display each task with:

-   title
-   priority
-   due date
-   completed status
-   notes if present

------------------------------------------------------------------------

# Overdue Logic

A task is **overdue** if:

-   `due_date` is before today
-   AND `completed` is false

Display overdue tasks clearly with text such as:

Overdue

------------------------------------------------------------------------

# Sorting Behavior

On the todo list show page:

1.  incomplete tasks first
2.  overdue tasks near the top
3.  sort remaining incomplete tasks by due date ascending
4.  completed tasks at the bottom

------------------------------------------------------------------------

# Validations and Business Rules

Implement the following:

-   cannot create a todo list without a title
-   cannot create a task without a title
-   completed tasks should not display as overdue
-   deleting a todo list deletes all associated tasks
-   due date can be blank
-   priority defaults to **medium** if not set

------------------------------------------------------------------------

# Nice-to-Have Features

Once the core app works, try adding some of these.

## Task Filters

Allow filtering tasks by:

-   all
-   active
-   completed
-   overdue

## Search Tasks

Search tasks within a list by title.

## Task Counts

Display:

-   total tasks
-   completed tasks
-   remaining tasks
-   overdue tasks

## Complete All Tasks

Add a button to mark all tasks in a list as completed.

## Styling

Add simple styling with:

-   CSS
-   Bootstrap
-   Tailwind

## Seed Data

Create sample lists and tasks in:

db/seeds.rb

------------------------------------------------------------------------

# Suggested Model Associations

TodoList has_many :tasks, dependent: :destroy

Task belongs_to :todo_list

------------------------------------------------------------------------

# Helpful Instance Methods

### Task

overdue?

Returns true if the task is overdue.

### TodoList

incomplete_tasks_count\
completed_tasks_count\
overdue_tasks_count

------------------------------------------------------------------------

# Suggested Enum

For `Task.priority`:

-   low
-   medium
-   high

------------------------------------------------------------------------

# What This App Practices

This project helps you practice:

-   Rails generators
-   migrations
-   models
-   validations
-   associations
-   nested routes
-   controllers
-   strong parameters
-   forms
-   partials
-   model logic
-   basic querying

------------------------------------------------------------------------

# Extra Challenge Version

Add users to the application.

### New Model

User

Relationships:

User has_many :todo_lists

TodoList belongs_to :user

Requirements:

-   users can only see their own lists
-   basic authentication (Devise or session-based login)

------------------------------------------------------------------------

# Recommended Build Order

Follow this order while building:

1.  TodoList CRUD
2.  Task CRUD inside a list
3.  Toggle complete/incomplete
4.  Overdue indicator
5.  Sorting tasks
6.  Validations
7.  Seed data
