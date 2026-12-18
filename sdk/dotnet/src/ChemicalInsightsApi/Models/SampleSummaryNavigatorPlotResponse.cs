using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Sample summary aggregated data for Navigator plot visualization
/// </summary>
public record SampleSummaryNavigatorPlotResponse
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
    /// Short source name for grouping
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("shortSourceName")]
    public string? ShortSourceName { get; init; }

    /// <summary>
    /// Harmonized medium classification
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("harmonizedMedium")]
    public string? HarmonizedMedium { get; init; }

    /// <summary>
    /// Type of count: n_samples or n_detections
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("countType")]
    public string? CountType { get; init; }

    /// <summary>
    /// Human-readable count type label: Samples or Detections
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("countTypeLabel")]
    public string? CountTypeLabel { get; init; }

    /// <summary>
    /// Count value for plotting (minimum 0.0001 for log scale)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("countPlot")]
    public double? CountPlot { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-smpl-smry-plot";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
