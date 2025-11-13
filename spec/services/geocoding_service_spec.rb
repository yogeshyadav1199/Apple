require 'rails_helper'

RSpec.describe GeocodingService do
  it 'resolves address to zipcode and coords', :vcr do
    result = described_class.resolve('1600 Pennsylvania Ave NW, Washington, DC')
    expect(result).not_to be_nil
    expect(result.zipcode).to be_present
    expect(result.latitude).to be_a(Float)
    expect(result.longitude).to be_a(Float)
  end
end
