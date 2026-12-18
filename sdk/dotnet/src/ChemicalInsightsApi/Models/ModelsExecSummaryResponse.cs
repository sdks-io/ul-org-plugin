using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;
using ChemicalInsightsApi.Core.Validation.Attributes;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Executive summary row indicating whether hazard model data is present for a chemical
/// </summary>
public record ModelsExecSummaryResponse
{
    /// <summary>
    /// Type of model
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("modelType")]
    public string? ModelType { get; init; }

    /// <summary>
    /// Model name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("model")]
    public string? Model { get; init; }

    /// <summary>
    /// Presence flag: 1 when model data is present and positive/reliable, 0 otherwise
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("present")]
    [Minimum(0)]
    [Maximum(1)]
    public int? Present { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
