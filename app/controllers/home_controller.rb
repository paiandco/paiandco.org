class HomeController < ApplicationController
  def index
    @members = Member.order(:id)
    @projects = Project.order(:id)
  end
end
