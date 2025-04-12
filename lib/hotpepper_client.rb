# lib/hotpepper_client.rb
require 'httparty'
require 'json' # ← ここを追加！

class HotpepperClient
  include HTTParty
  base_uri 'https://webservice.recruit.co.jp/hotpepper'

  def self.search(keyword)
    response = get('/gourmet/v1/', query: {
      key: ENV['HOTPEPPER_API_KEY'],
      keyword: keyword,
      format: 'json'
    })

    puts response.code
    puts response.body

    json = JSON.parse(response.body)
    json.dig("results", "shop") || []
  end
end
