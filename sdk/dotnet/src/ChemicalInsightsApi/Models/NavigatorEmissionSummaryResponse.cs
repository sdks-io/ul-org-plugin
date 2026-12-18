using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Cipher emission summary with source, country/region grouping, and record count
/// </summary>
public record NavigatorEmissionSummaryResponse
{
    /// <summary>
    /// Source identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("source")]
    public string? Source { get; init; }

    /// <summary>
    /// Country or region
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("countryRegion")]
    public string? CountryRegion { get; init; }

    /// <summary>
    /// Total number of records
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("totalRecords")]
    public long? TotalRecords { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-emission-summary";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
