using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Exposure card summary row from the exposure cache
/// </summary>
public record ExposureCardResponse
{
    /// <summary>
    /// Display order for the fixed exposure card row
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("displayOrder")]
    public int? DisplayOrder { get; init; }

    /// <summary>
    /// Source data label for the exposure card row
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sourceData")]
    public string? SourceData { get; init; }

    /// <summary>
    /// Distinct CiChem identifier count
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cichemCount")]
    public long? CichemCount { get; init; }

    /// <summary>
    /// Distinct CiChem identifier count across all exposure card sources
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("totalCount")]
    public long? TotalCount { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
