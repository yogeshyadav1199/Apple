require 'rails_helper'

RSpec.describe WeatherService do
  it 'fetches current, high, low', :vcr do
    data = described_class.fetch(lat: 38.8977, lon: -77.0365)
    expect(data[:current_temp]).to be_a(Numeric)
    expect(data[:high]).to be_a(Numeric)
    expect(data[:low]).to be_a(Numeric)
  end
end
