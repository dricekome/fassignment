class SearchController < ApplicationController
  def index
    if params[:keyword].present?
      @shops = HotpepperClient.search(params[:keyword],params[:len])
      #puts "@shopsのclass: #{@shops.class}"
      puts "@shopsの中身: #{@shops.inspect}"
    end
  end
  #座標検索  
  def geotest
    lat = params[:lat]
    lng = params[:lng]
    range = params[:range]
    len = params[:len]
    #puts "受け取った緯度: #{lat}"
    #puts "受け取った経度: #{lng}"
    #puts "range: #{range}"

    if lat.present? && lng.present?#緯度経度を両方受け取れた時
      #@shops = HotpepperClient.search_by_location(lat, lng)#検索に行く
      response = HotpepperClient.search_by_location(lat,lng,range,len)
      #puts "APIレスポンス全体":#{response.inspect}
      @shops = response["results"]["shop"] || []#店舗情報取り出し
      #puts "@shopsの中身: #{@shops.inspect}"#デバッグ用
    else
      @shops = []
      flash.now[:alert] = "位置情報が取得できませんでした。"
    end
  end
end

