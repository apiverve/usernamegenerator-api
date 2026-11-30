using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.UsernameGenerator
{
    /// <summary>
    /// Query options for the Username Generator API
    /// </summary>
    public class UsernameGeneratorQueryOptions
    {
        /// <summary>
        /// The email address to generate usernames from. A plus tag (john+news@) is dropped, and dots, dashes or underscores in the local part split it into name parts
        /// </summary>
        [JsonProperty("email")]
        public string Email { get; set; }

        /// <summary>
        /// The number of usernames to generate
        /// </summary>
        [JsonProperty("count")]
        public int? Count { get; set; }

        /// <summary>
        /// Only suggest handles this platform accepts (length and characters)
        /// </summary>
        [JsonProperty("platform")]
        public string Platform { get; set; }

        /// <summary>
        /// Longest handle to suggest (3 to 50); combined with platform, the shorter limit wins
        /// </summary>
        [JsonProperty("maxLength")]
        public int? MaxLength { get; set; }
    }
}
