using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Hierarchical assessment summary node for navigator visualization
/// </summary>
public record AssessmentNavigatorNode
{
    /// <summary>
    /// Node label (Total, exposure route, or assessment value type)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("labels")]
    public string? Labels { get; init; }

    /// <summary>
    /// Count of assessment records at this hierarchy level
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("n")]
    public double? N { get; init; }

    /// <summary>
    /// Parent node label for hierarchical relationship (null for root)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("parents")]
    public string? Parents { get; init; }

    /// <summary>
    /// Full hierarchical path identifier for unique node identification
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ids")]
    public string? Ids { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
