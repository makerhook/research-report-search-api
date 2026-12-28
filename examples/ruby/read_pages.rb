# Read a Range of Pages – Ruby example (stdlib only)
# Usage: MAKERHOOK_API_KEY=your-key ruby read_pages.rb
require "json"
require "net/http"
require "uri"

def call(method, url, body = nil)
  uri = URI(url)
  klass = { "GET" => Net::HTTP::Get, "POST" => Net::HTTP::Post, "PUT" => Net::HTTP::Put, "PATCH" => Net::HTTP::Patch, "DELETE" => Net::HTTP::Delete }[method]
  req = klass.new(uri)
  req["Authorization"] = "Bearer #{ENV.fetch("MAKERHOOK_API_KEY")}"
  if body
    req["Content-Type"] = "application/json"
    req.body = body
  end
  res = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) { |http| http.request(req) }
  abort "HTTP #{res.code}: #{res.body}" unless res.is_a?(Net::HTTPSuccess)
  res.body
end

uri = URI("https://api.makerhook.com/v1/account/reports/perfume-cosmetics-french-market/pages")
uri.query = URI.encode_www_form('from_page' => '10', 'to_page' => '12')
response = call("GET", uri.to_s)

puts JSON.pretty_generate(JSON.parse(response))
