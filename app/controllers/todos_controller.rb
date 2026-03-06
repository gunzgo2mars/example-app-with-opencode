class TodosController < ApplicationController
  before_action :set_todo, only: %i[ show edit update destroy ]

  def index
    @view_mode = params[:view] || "day"

    case @view_mode
    when "day"
      start_date = Date.today
      end_date = start_date
    when "week"
      start_date = Date.today.beginning_of_week
      end_date = Date.today.end_of_week
    when "month"
      start_date = Date.today.beginning_of_month
      end_date = Date.today.end_of_month
    else
      start_date = Date.today
      end_date = start_date
    end

    @todos = Todo.where(due_date: start_date..end_date).order(:due_date, :created_at)
  end

  def show
  end

  def new
    @todo = Todo.new
  end

  def create
    @todo = Todo.new(todo_params)

    respond_to do |format|
      if @todo.save
        format.html { redirect_to todos_path(view: params[:view_mode]), notice: "Todo was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def edit
  end

  def update
    respond_to do |format|
      if @todo.update(todo_params)
        format.html { redirect_to todos_path(view: params[:view_mode]), notice: "Todo was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @todo.destroy!

    respond_to do |format|
      format.html { redirect_to todos_path(view: params[:view_mode]), notice: "Todo was successfully destroyed." }
    end
  end

  private
    def set_todo
      @todo = Todo.find(params[:id])
    end

    def todo_params
      params.require(:todo).permit(:title, :description, :due_date, :status)
    end
end
