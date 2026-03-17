class TodoListsController < ApplicationController
  before_action :set_todo_list, only: %i[show edit update destroy]

  def index
    @todo_lists = TodoList.includes(:tasks).order(:title)
  end

  def show
    @active_tasks = @todo_list.tasks.active_for_display
    @completed_tasks = @todo_list.tasks.completed_for_display
  end

  def new
    @todo_list = TodoList.new
  end

  def create
    @todo_list = TodoList.new(todo_list_params)

    if @todo_list.save
      redirect_to @todo_list, notice: "Todo list created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @todo_list.update(todo_list_params)
      redirect_to @todo_list, notice: "Todo list updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @todo_list.destroy
    redirect_to todo_lists_path, notice: "Todo list deleted."
  end

  private

  def set_todo_list
    @todo_list = TodoList.find(params[:id])
  end

  def todo_list_params
    params.require(:todo_list).permit(:title, :description)
  end
end
