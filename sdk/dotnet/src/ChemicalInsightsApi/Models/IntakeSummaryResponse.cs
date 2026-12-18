using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

public record IntakeSummaryResponse
{
    /// <summary>
    /// Demographic percentile for inference data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("percentileInference")]
    public double? PercentileInference { get; init; }

    /// <summary>
    /// Demographic rank for inference data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("rankInference")]
    public double? RankInference { get; init; }

    /// <summary>
    /// Total number of chemicals in inferences data with Total demographic
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("totalChemsInferences")]
    public long? TotalChemsInferences { get; init; }

    /// <summary>
    /// 50th percentile exposure value (p50) from inference data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exposureInference")]
    public double? ExposureInference { get; init; }

    /// <summary>
    /// Method demographic percentile for prediction data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("percentilePrediction")]
    public double? PercentilePrediction { get; init; }

    /// <summary>
    /// Method demographic rank for prediction data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("rankPrediction")]
    public double? RankPrediction { get; init; }

    /// <summary>
    /// Total number of chemicals in predictions data with Total demographic and SEEM3-Consensus method
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("totalChemsPredictions")]
    public long? TotalChemsPredictions { get; init; }

    /// <summary>
    /// 50th percentile exposure value (p50) from prediction data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exposurePrediction")]
    public double? ExposurePrediction { get; init; }

    /// <summary>
    /// Chemical Insights Registry of Chemicals Identifier
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Exposure prediction method
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("method")]
    public string? Method { get; init; }

    /// <summary>
    /// Demographic group
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("demographic")]
    public string? Demographic { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
