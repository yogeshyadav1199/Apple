require 'rails_helper'

RSpec.describe ForecastCache do
  around do |example|
    original = Rails.cache
    Rails.cache = ActiveSupport::Cache::MemoryStore.new
    begin
      example.run
    ensure
      Rails.cache = original
    end
  end

  it 'writes and fetches by zipcode' do
    zipcode = '20500'
    data = { current_temp: 70, high: 75, low: 60 }
    described_class.write(zipcode, data)

    hit = described_class.fetch_by_zip(zipcode)
    expect(hit).not_to be_nil
    expect(hit.cached).to be(true)
    expect(hit.data).to eq(data)
  end
end
