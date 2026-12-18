using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Compact potency-by-assay-list navigator view: representative-sample, high-confidence active hits (hitc &gt;= 0.9) with AC50/cytotoxicity potency and their log10 values.
/// </summary>
public record BioactivityAssayListNavigatorPotencyAssayListResponse
{
    /// <summary>
    /// CIChem checksum chemical identifier used to join to CIRI chemical records
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Assay collection (list) name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayListName")]
    public string? AssayListName { get; init; }

    /// <summary>
    /// Name of the assay component endpoint (aeid)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayComponentEndpointName")]
    public string? AssayComponentEndpointName { get; init; }

    /// <summary>
    /// Half-maximal activity concentration, AC50 (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ac50")]
    public double? Ac50 { get; init; }

    /// <summary>
    /// Log10 of the AC50 concentration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("log10Ac50")]
    public double? Log10Ac50 { get; init; }

    /// <summary>
    /// Cytotoxicity burst median concentration (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxMedianUm")]
    public double? CytotoxMedianUm { get; init; }

    /// <summary>
    /// Log10 of the median cytotoxicity burst concentration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("log10CytotoxMedianUm")]
    public double? Log10CytotoxMedianUm { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
