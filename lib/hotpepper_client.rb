# lib/hotpepper_client.rb
require 'httparty'
require 'json' 

class HotpepperClient
  include HTTParty
  base_uri 'https://webservice.recruit.co.jp/hotpepper'
  #キーワードから店舗を検索する
  def self.search(keyword)
    response = get('/gourmet/v1/', query: {
      key: ENV['HOTPEPPER_API_KEY'],
      keyword: keyword,
      count: 30,
      format: 'json'
    })

    #puts response.code
    #puts response.body

    json = JSON.parse(response.body)
    json
  end
  #位置情報から店舗を検索する
  def self.search_by_location2(lat, lng,range)#,len)
    response = get('/gourmet/v1/', query: {
      key: ENV['HOTPEPPER_API_KEY'],
      lat: lat,     # 緯度
      lng: lng,     # 経度
      range: range, # 検索範囲/半径(1=約300m、2=約500m、3=約1000m、4=約2000m、5=約3000m)
      count: 100,    #最大の表示件数
      format: 'json'
    })
  
     # デバッグ出力
    #puts "レスポンスコード: #{response.code}"
    #puts "レスポンスボディ: #{response.body}" 

    json = JSON.parse(response.body)
    json
  end
#ページネーション対応
def self.search_by_location(lat, lng, range, keyword, len = 10, start = 1)
  #puts"稼働"
  response = get('/gourmet/v1/', query: {
    key: ENV['HOTPEPPER_API_KEY'],
    lat: lat,
    lng: lng,
    range: range,
    keyword: keyword,
    count: len,
    start: start,
    format: 'json'
  })

  #response.parsed_response
  json = JSON.parse(response.body)
  json
end


  #店舗詳細ページ
  def self.fetch_shop_by_id(id)
    #puts "hotpepper_clientが受け取ったid: #{id}"
    response = get('/gourmet/v1/', query: {
      key: ENV['HOTPEPPER_API_KEY'],
      id: id,
      format: 'json'
    })
    parsed = JSON.parse(response.body)
    parsed["results"]["shop"] || []
  end
  
end
