class HomeController < ApplicationController

  def index
    render template: 'home/welcome'
  end

end
