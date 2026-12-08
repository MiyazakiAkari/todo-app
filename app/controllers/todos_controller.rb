class TodosController < ApplicationController
    before_action :authenticate_user!

    def index
        @todos = Todo.preload(:user).order(due_date: :asc)
    end

    def new
        @todo = Todo.new
    end

    def create
        @todo = Todo.new(todo_params)
        @todo.user = current_user
        if @todo.save
            redirect_to todos_path, notice: 'タスクが作成されました。'
        else
            render :new
            flash.now[:alert] = 'タスクの作成に失敗しました。'
        end
    end

    def edit
        @todo = Todo.find(params[:id])
    end

    def update
        @todo = Todo.find(params[:id])
        @todo.user = current_user
        if @todo.update(todo_params)
            redirect_to todos_path, notice: 'タスクが更新されました。'
        else
            render :edit
        end
    end

    def destroy
        @todo = Todo.find(params[:id])
        @todo.destroy
        redirect_to todos_path, notice: 'タスクが削除されました。'
    end

    private
    def todo_params
        params.require(:todo).permit(:todo, :due_date)
    end
end
