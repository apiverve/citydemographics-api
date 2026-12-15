# [City Demographics API](https://apiverve.com/marketplace/citydemographics?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

City Demographics is a census data API for every US city, town and census-designated place, built on the American Community Survey. Look up a city by name and get population and median household income on every plan; paid plans add age, income, education, housing, employment and race, and details&#x3D;true adds commute, broadband, health insurance, poverty, language, veterans and housing age.

The City Demographics API provides a simple, reliable way to integrate city demographics functionality into your applications. Built for developers who need production-ready city demographics capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/citydemographics?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/citydemographics?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/citydemographics)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.CityDemographics)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-citydemographics/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_citydemographics)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/citydemographics)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_citydemographics)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callCityDemographicsAPI() {
    try {
        const params = new URLSearchParams({
            city: 'Austin',
            state: 'TX'
        });

        const response = await fetch(`https://api.apiverve.com/v1/citydemographics?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callCityDemographicsAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/citydemographics?city=Austin&state=TX" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/citydemographics
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/citydemographics) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.CityDemographics
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.CityDemographics) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-citydemographics
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-citydemographics/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_citydemographics
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_citydemographics) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/citydemographics
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/citydemographics) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_citydemographics
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_citydemographics) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:citydemographics-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/citydemographics-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [City Demographics API](https://apiverve.com/marketplace/citydemographics?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/citydemographics](https://docs.apiverve.com/ref/citydemographics)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The City Demographics API is commonly used for:

- **Web Applications** - Add city demographics features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with city demographics capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the City Demographics API:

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

## Support & Community

- 🏠 **API Home**: [City Demographics API](https://apiverve.com/marketplace/citydemographics?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
