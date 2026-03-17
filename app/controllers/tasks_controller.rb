class TasksController < ApplicationController
  before_action :set_todo_list
  before_action :set_task, only: %i[edit update destroy toggle]

  def new
    @task = @todo_list.tasks.new
  end

  def create
    @task = @todo_list.tasks.new(task_params)

    if @task.save
      redirect_to @todo_list, notice: "Task created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @task.update(task_params)
      redirect_to @todo_list, notice: "Task updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    redirect_to @todo_list, notice: "Task deleted."
  end

  def toggle
    @task.update!(completed: !@task.completed?)
    redirect_to @todo_list, notice: "Task status updated."
  end

  private

  def set_todo_list
    @todo_list = TodoList.find(params[:todo_list_id])
  end

  def set_task
    @task = @todo_list.tasks.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :notes, :due_date, :completed, :priority)
  end
end
