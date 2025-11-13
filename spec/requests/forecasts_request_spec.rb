require 'rails_helper'

RSpec.describe "Forecasts", type: :request do
  it 'renders new' do
    get root_path
    expect(response).to have_http_status(:ok)
  end

  it 'shows forecast for address by stubbing services' do
    allow(GeocodingService).to receive(:resolve).and_return(
      GeocodingService::Result.new(latitude: 38.8977, longitude: -77.0365, zipcode: '20500')
    )
    allow(WeatherService).to receive(:fetch).and_return(
      { current_temp: 70.5, high: 75.0, low: 60.0 }
    )

    post forecast_path, params: { address: '1600 Pennsylvania Ave NW, Washington, DC' }
    expect(response).to have_http_status(:ok)
    expect(response.body).to include('Current Temperature')
  end
end
