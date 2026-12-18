using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Study detections aggregated by source and medium for Navigator group population analysis
/// </summary>
public record StudyDetectionNavigatorBySourceResponse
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
    /// Short source name for grouping
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("shortSourceName")]
    public string? ShortSourceName { get; init; }

    /// <summary>
    /// Count of distinct studies
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nStudies")]
    public long? NStudies { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-grp-pop-by-source";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
