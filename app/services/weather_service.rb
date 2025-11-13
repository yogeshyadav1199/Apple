class WeatherService
  # Uses Open-Meteo (free) for current temperature and daily highs/lows
  # https://open-meteo.com/
  def self.fetch(lat:, lon:)
    conn = Faraday.new(url: 'https://api.open-meteo.com')
    resp = conn.get('/v1/forecast', {
      latitude: lat,
      longitude: lon,
      current: 'temperature_2m',
      daily: 'temperature_2m_max,temperature_2m_min',
      timezone: 'auto'
    })
    raise "Weather API error: #{resp.status}" unless resp.success?

    body = JSON.parse(resp.body)
    {
      current_temp: body.dig('current', 'temperature_2m'),
      high: (body.dig('daily', 'temperature_2m_max') || [])[0],
      low: (body.dig('daily', 'temperature_2m_min') || [])[0],
      raw: body
    }
  end
end
