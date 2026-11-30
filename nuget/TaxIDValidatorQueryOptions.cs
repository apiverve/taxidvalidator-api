using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.TaxIDValidator
{
    /// <summary>
    /// Query options for the Tax ID Validator API
    /// </summary>
    public class TaxIDValidatorQueryOptions
    {
        /// <summary>
        /// The US Tax ID to validate (SSN, EIN, or ITIN format)
        /// </summary>
        [JsonProperty("taxid")]
        public string Taxid { get; set; }

        /// <summary>
        /// Optional: skip auto-detection and validate as this type (ssn, ein or itin). Use it for unformatted EINs, which otherwise read as SSNs
        /// </summary>
        [JsonProperty("type")]
        public string Type { get; set; }
    }
}
