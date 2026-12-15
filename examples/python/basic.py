"""
City Demographics API - Basic Usage Example

This example demonstrates the basic usage of the City Demographics API.
API Documentation: https://docs.apiverve.com/ref/citydemographics
"""

import os
import requests
import json

API_KEY = os.getenv('APIVERVE_API_KEY', 'YOUR_API_KEY_HERE')
API_URL = 'https://api.apiverve.com/v1/citydemographics'

def call_citydemographics_api():
    """
    Make a GET request to the City Demographics API
    """
    try:
        # Query parameters
        params &#x3D; {&#x27;city&#x27;: &#x27;Austin&#x27;, &#x27;state&#x27;: &#x27;TX&#x27;}

        headers = {
            'x-api-key': API_KEY
        }

        response = requests.get(API_URL, headers=headers, params=params)

        # Raise exception for HTTP errors
        response.raise_for_status()

        data = response.json()

        # Check API response status
        if data.get('status') == 'ok':
            print('✓ Success!')
            print('Response data:', json.dumps(data['data'], indent=2))
            return data['data']
        else:
            print('✗ API Error:', data.get('error', 'Unknown error'))
            return None

    except requests.exceptions.RequestException as e:
        print(f'✗ Request failed: {e}')
        return None

if __name__ == '__main__':
    print('📤 Calling City Demographics API...\n')

    result = call_citydemographics_api()

    if result:
        print('\n📊 Final Result:')
        print(json.dumps(result, indent=2))
    else:
        print('\n✗ API call failed')
