# City Demographics API - PHP Package

City Demographics is a census data API for every US city, town and census-designated place, built on the American Community Survey. Look up a city by name and get population and median household income on every plan; paid plans add age, income, education, housing, employment and race, and details=true adds commute, broadband, health insurance, poverty, language, veterans and housing age.

## Installation

Install via Composer:

```bash
composer require apiverve/citydemographics
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Citydemographics\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'city' => 'Austin',
    'state' => 'TX',
    'details' => true
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Citydemographics\Client;
use APIVerve\Citydemographics\Exceptions\APIException;
use APIVerve\Citydemographics\Exceptions\ValidationException;

try {
    $response = $client->execute(['city' => 'Austin', 'state' => 'TX', 'details' => true]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "city": "Austin",
    "placeType": "city",
    "state": "Texas",
    "stateCode": "TX",
    "county": null,
    "placeFips": "4805000",
    "acsYear": 2024,
    "population": {
      "total": 979539,
      "male": 502957,
      "female": 476582,
      "medianAge": 34.7
    },
    "income": {
      "medianHousehold": 93658,
      "perCapita": 62862,
      "medianHouseholdTopCoded": false
    },
    "housing": {
      "medianHomeValue": 555300,
      "medianRent": 1729,
      "totalUnits": 483071,
      "occupiedUnits": 456113,
      "vacantUnits": 26958,
      "ownerOccupied": 198180,
      "renterOccupied": 257933,
      "homeOwnershipRate": 43.4,
      "medianHomeValueTopCoded": false,
      "medianRentTopCoded": false,
      "averageHouseholdSize": 2.1
    },
    "education": {
      "collegeEducatedPct": 59.6,
      "bachelors": 257286,
      "masters": 116667,
      "professional": 25905,
      "doctorate": 19180
    },
    "employment": {
      "laborForce": 618464,
      "unemployed": 28955,
      "unemploymentRate": 4.7
    },
    "race": {
      "white": {
        "count": 538688,
        "percent": 55
      },
      "black": {
        "count": 74336,
        "percent": 7.6
      },
      "asian": {
        "count": 89408,
        "percent": 9.1
      },
      "hispanic": {
        "count": 312597,
        "percent": 31.9
      }
    },
    "formatted": {
      "medianHouseholdIncome": "$93,658",
      "perCapitaIncome": "$62,862",
      "medianHomeValue": "$555,300",
      "medianRent": "$1,729"
    },
    "otherMatches": [],
    "details": {
      "households": 456113,
      "age": {
        "under18Pct": 18,
        "over65Pct": 10.4
      },
      "commute": {
        "meanMinutes": 23.7,
        "driveAlonePct": 56,
        "publicTransitPct": 2,
        "walkedPct": 2.5,
        "workFromHomePct": 30.7
      },
      "broadbandPct": 93.8,
      "healthInsuredPct": 87.6,
      "povertyRate": 12,
      "otherLanguagePct": 30.3,
      "veteranPct": 3.8,
      "giniIndex": 0.4859,
      "medianYearBuilt": 1994,
      "rentBurdenPct": 29.1
    }
  }
}
```

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/citydemographics?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/citydemographics?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/citydemographics?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
