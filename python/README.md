City Demographics API
============

City Demographics is a census data API for every US city, town and census-designated place, built on the American Community Survey. Look up a city by name and get population and median household income on every plan; paid plans add age, income, education, housing, employment and race, and details=true adds commute, broadband, health insurance, poverty, language, veterans and housing age.


[![PyPI version](https://img.shields.io/pypi/v/apiverve-citydemographics.svg)](https://pypi.org/project/apiverve-citydemographics/)

This is a Python wrapper for the [City Demographics API](https://apiverve.com/marketplace/citydemographics?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Installation

Using `pip`:

```bash
pip install apiverve-citydemographics
```

Using `pip3`:

```bash
pip3 install apiverve-citydemographics
```

---

## Configuration

Before using the City Demographics API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```python
from apiverve_citydemographics.apiClient import CitydemographicsAPIClient

# Initialize the client with your APIVerve API key
api = CitydemographicsAPIClient("[YOUR_API_KEY]")

query = {
    "city": "Austin",
    "state": "TX",
    "details": true
}

try:
    # Make the API call
    result = api.execute(query)

    # Print the result
    print(result)
except Exception as e:
    print(f"Error: {e}")
```

---

## Usage

The City Demographics API documentation is found here: [https://docs.apiverve.com/ref/citydemographics](https://docs.apiverve.com/ref/citydemographics?utm_source=pypi&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```python
# Import the client module
from apiverve_citydemographics.apiClient import CitydemographicsAPIClient

# Initialize the client with your APIVerve API key
api = CitydemographicsAPIClient("[YOUR_API_KEY]")
```

---

## Perform Request

Using the API client, you can perform requests to the API.

###### Define Query

```python
query = {
    "city": "Austin",
    "state": "TX",
    "details": true
}
```

###### Simple Request

```python
# Make a request to the API
result = api.execute(query)

# Print the result
print(result)
```

###### Example Response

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

---

## Error Handling

The API client provides comprehensive error handling through the `CitydemographicsAPIClientError` exception. Here are some examples:

### Basic Error Handling

```python
from apiverve_citydemographics.apiClient import CitydemographicsAPIClient, CitydemographicsAPIClientError

api = CitydemographicsAPIClient("[YOUR_API_KEY]")

query = {
    "city": "Austin",
    "state": "TX",
    "details": true
}

try:
    result = api.execute(query)
    print("Success!")
    print(result)
except CitydemographicsAPIClientError as e:
    print(f"API Error: {e.message}")
    if e.status_code:
        print(f"Status Code: {e.status_code}")
    if e.response:
        print(f"Response: {e.response}")
```

### Handling Specific Error Types

```python
from apiverve_citydemographics.apiClient import CitydemographicsAPIClient, CitydemographicsAPIClientError

api = CitydemographicsAPIClient("[YOUR_API_KEY]")

query = {
    "city": "Austin",
    "state": "TX",
    "details": true
}

try:
    result = api.execute(query)

    # Check for successful response
    if result.get('status') == 'success':
        print("Request successful!")
        print(result.get('data'))
    else:
        print(f"API returned an error: {result.get('error')}")

except CitydemographicsAPIClientError as e:
    # Handle API client errors
    if e.status_code == 401:
        print("Unauthorized: Invalid API key")
    elif e.status_code == 429:
        print("Rate limit exceeded")
    elif e.status_code >= 500:
        print("Server error - please try again later")
    else:
        print(f"API error: {e.message}")
except Exception as e:
    # Handle unexpected errors
    print(f"Unexpected error: {str(e)}")
```

### Using Context Manager (Recommended)

The client supports the context manager protocol for automatic resource cleanup:

```python
from apiverve_citydemographics.apiClient import CitydemographicsAPIClient, CitydemographicsAPIClientError

query = {
    "city": "Austin",
    "state": "TX",
    "details": true
}

# Using context manager ensures proper cleanup
with CitydemographicsAPIClient("[YOUR_API_KEY]") as api:
    try:
        result = api.execute(query)
        print(result)
    except CitydemographicsAPIClientError as e:
        print(f"Error: {e.message}")
# Session is automatically closed here
```

---

## Advanced Features

### Debug Mode

Enable debug logging to see detailed request and response information:

```python
from apiverve_citydemographics.apiClient import CitydemographicsAPIClient

# Enable debug mode
api = CitydemographicsAPIClient("[YOUR_API_KEY]", debug=True)

query = {
    "city": "Austin",
    "state": "TX",
    "details": true
}

# Debug information will be printed to console
result = api.execute(query)
```

### Manual Session Management

If you need to manually manage the session lifecycle:

```python
from apiverve_citydemographics.apiClient import CitydemographicsAPIClient

api = CitydemographicsAPIClient("[YOUR_API_KEY]")

query = {
    "city": "Austin",
    "state": "TX",
    "details": true
}

try:
    result = api.execute(query)
    print(result)
finally:
    # Manually close the session when done
    api.close()
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=pypi&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=pypi&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
