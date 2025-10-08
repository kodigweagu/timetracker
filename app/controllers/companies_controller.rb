class CompaniesController < ApplicationController
  def index
    @companies = Company.all
  end

  def show
    @company_id = params[:id]
    @company = Company.find(@company_id)
  end

end