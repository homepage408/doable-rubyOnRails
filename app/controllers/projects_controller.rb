class ProjectsController < ApplicationController
  def index
    @projects = Project.all
  end

  def show
    @project = Project.find(params[:id])
  end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new(project_params)

    flash[:notice] = "Project was successfully created."
    if @project.save
      redirect_to projects_path, notice: "Project was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @project = Project.find(params[:id])
  end

  def update
    @project = Project.find(params[:id])

    flash[:notice] = "Project was successfully updated."
    if @project.update(project_params)
      redirect_to project_path, notice: "Project was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end


  def destroy
    @project = Project.find(params[:id])
    @project.destroy
    # flash[:notice] = "Project was successfully deleted."
    redirect_to projects_path, notice: "Project was successfully deleted."
  end

  def project_params
    params.require(:project).permit(:name)
  end
end
