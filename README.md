# Forecast Service (Rails)

A simple Rails app that accepts a user address, resolves it to a zipcode, retrieves the current temperature plus high/low via Open‑Meteo, and caches results by zipcode for 30 minutes with an indicator when served from cache.

## Setup

```bash
bundle install
bin/rails db:prepare
bin/rails dev:cache # enable cache in development
bin/rails s
```

Visit http://localhost:3000 and enter an address.

## Configuration

- Geocoding via OpenStreetMap (Nominatim) using the `geocoder` gem; no API key required.
- Weather via Open‑Meteo; no API key required.
- Add secrets in `.env` if you switch providers that need keys.

## Decomposition

- `GeocodingService`: address -> { lat, lon, zipcode }
- `WeatherService`: lat/lon -> { current_temp, high, low }
- `ForecastCache`: cache-aside by zipcode with 30-minute TTL
- `ForecastsController` + views: user input and display

## Design Patterns

- Service Objects for integration boundaries
- Cache-aside strategy keyed by zipcode

## Scalability Considerations

- Zip-based caching lowers API calls; extend with background refresh, rate limiting, and per-zip invalidation.
- Swap providers behind the services without changing controllers/views.

## Testing

- RSpec for services and requests.
- VCR + WebMock for deterministic weather API tests (recorded on first run).
