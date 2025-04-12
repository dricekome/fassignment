class SearchController < ApplicationController
  def index
    if params[:keyword].present?
      @shops = HotpepperClient.search(params[:keyword])
      puts "@shopsのclass: #{@shops.class}"
      puts "@shopsの中身: #{@shops.inspect}"
    end
  end  
end

