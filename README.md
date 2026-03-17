# Todo App Rails

Small Rails 8 todo app built from [`SPEC.md`](/Users/thomasfung/src/TodoAppRails/SPEC.md). It supports todo list CRUD, nested task CRUD, completion toggling, overdue highlighting, task sorting, and seed data.

## Setup

```bash
bundle install
bin/rails db:migrate
bin/rails db:seed
bin/rails server
```

Run tests with:

```bash
bin/rails test
```

## Core Features

- Create, edit, view, and delete todo lists.
- Create, edit, delete, and toggle tasks inside a list.
- Show incomplete tasks first and completed tasks in a separate section.
- Highlight overdue active tasks.
- Track total, remaining, completed, and overdue counts for each list.

## Architecture

```mermaid
flowchart LR
  B[Browser] --> TLC[TodoListsController]
  B --> TC[TasksController]
  TLC --> TL[TodoList]
  TC --> TL
  TC --> T[Task]
  TL -->|has_many dependent: destroy| T
```

```mermaid
sequenceDiagram
  participant U as User
  participant TC as TasksController
  participant T as Task
  participant TLC as TodoListsController

  U->>TC: PATCH /todo_lists/:todo_list_id/tasks/:id/toggle
  TC->>T: update completed flag
  TC-->>U: redirect to todo list show
  U->>TLC: GET /todo_lists/:id
  TLC->>T: load active/completed tasks
  TLC-->>U: render updated list view
```
