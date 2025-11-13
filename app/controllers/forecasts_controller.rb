class ForecastsController < ApplicationController
  def new; end

  def show
    address = params[:address].to_s
    return redirect_to root_path, alert: 'Please enter an address.' if address.blank?

    geo = GeocodingService.resolve(address)
    return redirect_to root_path, alert: 'Unable to geocode the address.' if geo.nil? || geo.zipcode.blank?

    cache_hit = ForecastCache.fetch_by_zip(geo.zipcode)
    if cache_hit
      @from_cache = true
      @zipcode = geo.zipcode
      @forecast = cache_hit.data
      return render :show
    end

    forecast = WeatherService.fetch(lat: geo.latitude, lon: geo.longitude)
    ForecastCache.write(geo.zipcode, forecast)

    @from_cache = false
    @zipcode = geo.zipcode
    @forecast = forecast

    render :show
  rescue => e
    Rails.logger.error("Forecast error: #{e.message}")
    redirect_to root_path, alert: 'Failed to retrieve forecast. Please try again.'
  end
end
