class GeocodingService
  # Value object representing a successful geocoding result
  Result = Struct.new(:latitude, :longitude, :zipcode, keyword_init: true)

  # Resolve an input address string into coordinates and zipcode.
  # Returns nil when resolution fails or zipcode is unavailable.
  def self.resolve(address)
    return nil if address.to_s.strip.empty?

    location = Geocoder.search(address).first
    return nil unless location

    zipcode = (location.postal_code || location.data.dig("address", "postcode")).to_s.strip
    return nil if zipcode.empty?

    Result.new(
      latitude: location.latitude.to_f,
      longitude: location.longitude.to_f,
      zipcode: zipcode
    )
  end
end
