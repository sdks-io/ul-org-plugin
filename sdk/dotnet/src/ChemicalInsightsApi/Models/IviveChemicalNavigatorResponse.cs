using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// IVIVE chemicals Cipher projection with display-formatted values for UI consumption
/// </summary>
public record IviveChemicalNavigatorResponse
{
    /// <summary>
    /// Surrogate row identifier for the materialized view.
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// Internal chemical identifier used by Chemical Insights.
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Name of the physico-chemical property (e.g. molecular weight, logP, pKa).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chempropProperty")]
    public string? ChempropProperty { get; init; }

    /// <summary>
    /// Value of the physico-chemical property.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chempropValue")]
    public string? ChempropValue { get; init; }

    /// <summary>
    /// Date this materialized view was refreshed/exported.
    /// </summary>
    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    /// <summary>
    /// Semantic version of the data contract for this materialized view.
    /// </summary>
    [JsonPropertyName("dataVersion")]
    public required string DataVersion
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Display-formatted value with business logic applied for UI rendering. Format varies by property: logP shows 'logP: {value}', logHenry includes volatility classification, plasmaIonization shows capitalized value with pH suffix, pKa fields show equilibria or absence message, logD74 and logMA have descriptive prefixes. Returns null for unrecognized properties.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("displayValue")]
    public string? DisplayValue { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-ivive-chemicals";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
