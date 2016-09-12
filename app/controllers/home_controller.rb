class HomeController < ApplicationController
  skip_before_action :authenticate_user!

  def index
    render template: 'home/welcome'
  end

end
