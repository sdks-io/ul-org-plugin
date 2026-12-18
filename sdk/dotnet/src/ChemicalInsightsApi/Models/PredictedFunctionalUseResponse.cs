using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Predicted functional use for chemicals in CiExpo-Use based on Quantitative Structure Use Relationship models of Phillips et al., doi: 10.1039/C6GC02744J
/// </summary>
public record PredictedFunctionalUseResponse
{
    /// <summary>
    /// Table primary key
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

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
    /// Harmonized functional use as defined in Phillips et al., doi: 10.1039/C6GC02744J
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("harmonizedFunctionalUse")]
    public string? HarmonizedFunctionalUse { get; init; }

    /// <summary>
    /// Probability of the chemical having the harmonized functional use, as predicted by the QSUR model in Phillips et al., doi: 10.1039/C6GC02744J
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("probability")]
    public double? Probability { get; init; }

    /// <summary>
    /// Date exported from database
    /// </summary>
    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    /// <summary>
    /// Database version
    /// </summary>
    [JsonPropertyName("dataVersion")]
    public required string DataVersion
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
