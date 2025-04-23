class SearchController < ApplicationController
  def index
    puts "ﾄﾝだよ！"
    keyword = params[:keyword]
    puts "受け取ったキーワード:#{keyword}"
    if params[:keyword].present?
      response = HotpepperClient.search(params[:keyword])
      @shops = response["results"]["shop"] || []
      #@shops = Kaminari.paginate_array(shops_array).page(params[:page]).per(10)
      #puts "@shopsのclass: #{@shops.class}"
      #puts "@shopsの中身: #{@shops.inspect}"
    end
  end
  #座標検索  
  def geosearch
    lat = params[:lat]
    lng = params[:lng]
    range = params[:range]
    #len = params[:len] || 10
    #puts "受け取った緯度: #{lat}"
    #puts "受け取った経度: #{lng}"
    #puts "range: #{range}"

    if lat.present? && lng.present?#緯度経度を両方受け取れた時
      #@shops = HotpepperClient.search_by_location(lat, lng)#検索に行く
      response = HotpepperClient.search_by_location(lat,lng,range)#,len)
      #puts "APIレスポンス全体":#{response.inspect}
      @shops = response["results"]["shop"] || []#店舗の情報取り出し
      #puts "@shopsの中身: #{@shops.inspect}"#デバッグ用
    else
      @shops = []
      flash.now[:alert] = "位置情報が取得できませんでした。"
    end
  end


#検索結果画面
  def results
    lat = params[:lat]
    lng = params[:lng]
    range = params[:range]
    keyword = params[:keyword] || []
    len = (params[:len] || 10).to_i
    page = (params[:page] || 1).to_i
    start = (page - 1) * len + 1

    response = HotpepperClient.search_by_location(lat, lng, range, keyword, len, start)

    shops_array = response["results"]["shop"] || []
    total_count = response["results"]["results_available"] || 0

    @shops = Kaminari.paginate_array(shops_array, total_count: total_count).page(page).per(len)
    @shops.each do |shop|
      shop["distance"] = haversine_distance(
        lat.to_f, lng.to_f,
        shop["lat"].to_f, shop["lng"].to_f
      )
    end    
    @total_results = total_count
  end


  def info
    shop_id = params[:id]
    puts "受け取ったid: #{shop_id}"
    shop_data = HotpepperClient.fetch_shop_by_id(shop_id)
    puts "取得したデータ: #{shop_data.inspect}"
    @shop = shop_data.first
  end
end

#距離計算
def haversine_distance(lat1, lng1, lat2, lng2)
  # ラジアンに換算
  lat_x_rad = lat1 * Math::PI / 180
  lng_x_rad = lng1 * Math::PI / 180
  lat_y_rad = lat2 * Math::PI / 180
  lng_y_rad = lng2 * Math::PI / 180

  lat_d = lat_x_rad - lat_y_rad # 緯度差
  lng_d = lng_x_rad - lng_y_rad # 経度差

  lat_avg = (lat_x_rad + lat_y_rad) / 2.0 # 緯度平均

  e = 0.081819191042815791 # e: 地球の離心率 (GRS80に従う)

  equatorial_radius = 6378137.0 # a: 赤道半径(m) (GRS80に従う)

  w = Math.sqrt(1.0 - (e ** 2) * Math.sin(lat_avg) ** 2) # 子午線・卯酉線曲率半径の分母

  m = equatorial_radius * (1.0 - e ** 2) / w ** 3 # 子午線曲率半径
  n = equatorial_radius / w # 卯酉線曲率曲率半径

  t1 = lat_d * m
  t2 = lng_d * n * Math.cos(lat_avg)

  c=Math.sqrt(t1 ** 2 + t2 ** 2).round(1)
  (c/1000).round(2)
end

