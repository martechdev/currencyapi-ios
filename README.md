# Currencyapi (CocoaPods)

- Website: https://currencyapi.com
- Docs: https://currencyapi.com/docs

## Installation
```ruby
pod 'Currencyapi', :git => 'https://github.com/martechdev/currencyapi-ios.git', :tag => '0.1.0'
```

## Usage
```swift
import Currencyapi
let client = CurrencyApiClient(configuration: .init(apiKey: "YOUR_API_KEY"))
let latest = try await client.latest(["base_currency": "USD", "currencies": "EUR,GBP"]) 
```

## Examples

### Convert amount
```swift
let convert = try await client.latest(["base_currency": "USD", "currencies": "EUR"]) // then compute amount * rate
```

### Historical range
```swift
// You can call other endpoints (add helpers as needed)
```
