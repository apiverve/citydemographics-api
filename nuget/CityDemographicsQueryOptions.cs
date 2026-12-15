using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.CityDemographics
{
    /// <summary>
    /// Query options for the City Demographics API
    /// </summary>
    public class CityDemographicsQueryOptions
    {
        /// <summary>
        /// City or town name (Austin, St. Louis, Nashville). "Austin, TX" also works without the state parameter
        /// </summary>
        [JsonProperty("city")]
        public string City { get; set; }

        /// <summary>
        /// Two-letter state code or state name. Without it the most populous place with that name answers and otherMatches lists the rest
        /// </summary>
        [JsonProperty("state")]
        public string State { get; set; }

        /// <summary>
        /// Include the extended profile: commute, broadband, health insurance, poverty, language, veterans, age bands, housing age and rent burden
        /// </summary>
        [JsonProperty("details")]
        public bool? Details { get; set; }
    }
}
