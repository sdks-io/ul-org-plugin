using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Study detections aggregated by country and medium for Navigator group population analysis
/// </summary>
public record StudyDetectionNavigatorByCountryResponse
{
    /// <summary>
    /// Chemical identifier
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Harmonized medium classification
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("harmonizedMedium")]
    public string? HarmonizedMedium { get; init; }

    /// <summary>
    /// Country name for grouping
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("country")]
    public string? Country { get; init; }

    /// <summary>
    /// Count of distinct studies
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nStudies")]
    public long? NStudies { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-grp-pop-by-country";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
