class SearchController < ApplicationController
  def index
    if params[:keyword].present?
      @shops = HotpepperClient.search(params[:keyword],params[:len])
      #puts "@shopsのclass: #{@shops.class}"
      puts "@shopsの中身: #{@shops.inspect}"
    end
  end
  #座標検索  
  def geosearch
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
      @shops = response["results"]["shop"] || []#店舗の情報取り出し
      #puts "@shopsの中身: #{@shops.inspect}"#デバッグ用
    else
      @shops = []
      flash.now[:alert] = "位置情報が取得できませんでした。"
    end
  end
#検索結果一覧画面
  def results
    lat = params[:lat]
    lng = params[:lng]
    range = params[:range]
    len = params[:len]
    #puts "受け取った緯度: #{lat}"
    #puts "受け取った経度: #{lng}"
    #puts "range: #{range}"

    if lat.present? && lng.present?#緯度経度を両方受け取れた時
      response = HotpepperClient.search_by_location(lat,lng,range,len)#APIから情報取得
      shops_array = response["results"]["shop"] || []#店舗情報取り出し
      #puts "APIレスポンス全体":#{response.inspect}
      @shops = Kaminari.paginate_array(shops_array).page(params[:page]).per(5)#ページングに対応させる
      #puts "@shopsの中身: #{@shops.inspect}"#デバッグ用
    else
      @shops = Kaminari.paginate_array([]).page(params[:page]).per(10)
      flash.now[:alert] = "位置情報が取得できませんでした。"
    end
  end

  def info
    shop_id = params[:id]
    puts "受け取ったid: #{shop_id}"
    shop_data = HotpepperClient.fetch_shop_by_id(shop_id)
    puts "取得したデータ: #{shop_data.inspect}"
    @shop = shop_data.first
  end
end

