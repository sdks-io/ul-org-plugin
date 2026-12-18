using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Cipher assay-list active endpoint histogram projection: per-substance x assay-list tested/active counts and percent active (mc + sc).
/// </summary>
public record BioactivitySummaryAssayListNavigatorLstActiveHistoResponse
{
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("dsstoxSubstanceId")]
    public string? DsstoxSubstanceId { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayListName")]
    public string? AssayListName { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssayEndpointsTested")]
    public long? NAssayEndpointsTested { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssayEndpointsActive")]
    public long? NAssayEndpointsActive { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pctAssayEndpointsActive")]
    public double? PctAssayEndpointsActive { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssayEndpointsTestedSc")]
    public long? NAssayEndpointsTestedSc { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssayEndpointsActiveSc")]
    public long? NAssayEndpointsActiveSc { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pctAssayEndpointsActiveSc")]
    public double? PctAssayEndpointsActiveSc { get; init; }

    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    [JsonPropertyName("dataVersion")]
    public required string DataVersion
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
