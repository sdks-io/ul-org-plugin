using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Cipher mBC distribution histogram projection: active-hit assay endpoint name and AC50 potency.
/// </summary>
public record McRepresentativeSampleNavigatorMbcDistHistoResponse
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
    /// DSSTox substance identifier (DTXSID) for the tested chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("dsstoxSubstanceId")]
    public string? DsstoxSubstanceId { get; init; }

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

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
