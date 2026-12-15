# City Demographics API

City Demographics is a census data API for every US city, town and census-designated place, built on the American Community Survey. Look up a city by name and get population and median household income on every plan; paid plans add age, income, education, housing, employment and race, and details=true adds commute, broadband, health insurance, poverty, language, veterans and housing age.

[![npm version](https://img.shields.io/npm/v/@apiverve/citydemographics.svg)](https://www.npmjs.com/package/@apiverve/citydemographics)

This is a JavaScript wrapper for the [City Demographics API](https://apiverve.com/marketplace/citydemographics?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/citydemographics
```

Using yarn:
```shell
yarn add @apiverve/citydemographics
```

---

## Configuration

Before using the City Demographics API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The City Demographics API documentation is found here: [https://docs.apiverve.com/ref/citydemographics](https://docs.apiverve.com/ref/citydemographics?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const citydemographicsAPI = require('@apiverve/citydemographics');
const api = new citydemographicsAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  city: "Austin",
  state: "TX",
  details: false
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  city: "Austin",
  state: "TX",
  details: false
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  city: "Austin",
  state: "TX",
  details: false
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
