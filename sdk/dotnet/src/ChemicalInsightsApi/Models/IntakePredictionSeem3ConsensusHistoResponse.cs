using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

public record IntakePredictionSeem3ConsensusHistoResponse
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
    /// Median exposure prediction
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("p50")]
    public double? P50 { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "seem3-consensus-histo";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
