class ForecastCache
  TTL = 30.minutes
  CacheResult = Struct.new(:data, :cached, keyword_init: true)

  def self.fetch_by_zip(zipcode)
    key = cache_key(zipcode)
    cached = Rails.cache.read(key)
    return CacheResult.new(data: cached, cached: true) if cached
    nil
  end

  def self.write(zipcode, data)
    Rails.cache.write(cache_key(zipcode), data, expires_in: TTL)
  end

  def self.cache_key(zipcode)
    "forecast:zipcode:#{zipcode}"
  end
end
