class PeopleController < ApplicationController
  def show
    @member = Member.find_by!(slug: params[:slug])
  end
end
