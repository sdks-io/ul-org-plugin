using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Cipher targeted-assay executive summary projection: compact per-substance mc/sc endpoint counts and percentages.
/// </summary>
public record BioactivitySummaryNavigatorTaExecSumResponse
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
    /// Count of mc endpoints active for the chemical (in the collection)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssayEndpointsActive")]
    public long? NAssayEndpointsActive { get; init; }

    /// <summary>
    /// Count of mc endpoints tested for the chemical (in the collection)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssayEndpointsTested")]
    public long? NAssayEndpointsTested { get; init; }

    /// <summary>
    /// Percent of tested mc endpoints active: active/tested x 100
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pctAssayEndpointsActive")]
    public double? PctAssayEndpointsActive { get; init; }

    /// <summary>
    /// Count of sc endpoints active for the chemical (in the collection)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssayEndpointsActiveSc")]
    public long? NAssayEndpointsActiveSc { get; init; }

    /// <summary>
    /// Count of sc endpoints tested for the chemical (in the collection)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssayEndpointsTestedSc")]
    public long? NAssayEndpointsTestedSc { get; init; }

    /// <summary>
    /// Percent of tested sc endpoints active: active/tested x 100
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pctAssayEndpointsActiveSc")]
    public double? PctAssayEndpointsActiveSc { get; init; }

    /// <summary>
    /// Date the source data were exported from invitrodb/HTTK
    /// </summary>
    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    /// <summary>
    /// Version tag of the served data snapshot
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
