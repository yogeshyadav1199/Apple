require 'vcr'
require 'webmock/rspec'

VCR.configure do |config|
  config.cassette_library_dir = 'spec/vcr'
  config.hook_into :webmock
  config.default_cassette_options = { record: :once }
  config.allow_http_connections_when_no_cassette = false
  config.configure_rspec_metadata!
end

WebMock.disable_net_connect!(allow_localhost: true)
