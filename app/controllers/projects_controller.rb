class ProjectsController < ApplicationController
  def index
    @projects = Project.all
  end

  def show
    @project_id = params[:id]
    @project = Project.find(@project_id)
  end
end
