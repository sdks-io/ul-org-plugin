using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

public record IntakePredictionSeem3ConsensusPathTilesResponse
{
    /// <summary>
    /// Chemical Insights Chemical Identifier
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Probability of dietary pathway from SEEM framework, rounded to two decimal places
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("probabilityDietary")]
    public double? ProbabilityDietary { get; init; }

    /// <summary>
    /// Probability of residential/consumer pathway from SEEM framework, rounded to two decimal places
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("probabilityResidential")]
    public double? ProbabilityResidential { get; init; }

    /// <summary>
    /// Probability of far field pesticide pathway from SEEM framework, rounded to two decimal places
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("probabilityFfpesticide")]
    public double? ProbabilityFfpesticide { get; init; }

    /// <summary>
    /// Probability of industrial pathway from SEEM framework, rounded to two decimal places
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("probabilityIndustrial")]
    public double? ProbabilityIndustrial { get; init; }

    /// <summary>
    /// Chemical within SEEM domain; null when no matching SEEM3-Consensus prediction exists
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("inSeemAd")]
    public bool? InSeemAd { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "seem3-consensus-path-tiles";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
