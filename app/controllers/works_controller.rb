class WorksController < ApplicationController
  def index
    if params[:days]
      @works = Work.recentdays(params[:days].to_i).includes(:user, :project).order(datetimeperformed: :desc)
    else
      @works = Work.includes(:user, :project).order(:'users.fname', :'project.name', :datetimeperformed, :hours).all
    end
  end

  def show
    @work = Work.find(params[:id])
  end
end
