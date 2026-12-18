using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Per-substance x assay-list combined mc + sc summary (full outer join).
/// </summary>
public record BioactivitySummaryAssayListResponse
{
    /// <summary>
    /// Surrogate bigint row key for this materialized view (ROW_NUMBER)
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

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
    /// invitrodb assay list (collection) id
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayListId")]
    public int? AssayListId { get; init; }

    /// <summary>
    /// Assay collection (list) name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayListName")]
    public string? AssayListName { get; init; }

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
    /// Number of assay endpoints defined in the collection
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssayEndpointsInList")]
    public long? NAssayEndpointsInList { get; init; }

    /// <summary>
    /// Percent of tested mc endpoints active: active/tested x 100
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pctAssayEndpointsActive")]
    public double? PctAssayEndpointsActive { get; init; }

    /// <summary>
    /// Percent of collection endpoints screened (mc): tested/in_list x 100
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pctScreened")]
    public double? PctScreened { get; init; }

    /// <summary>
    /// Minimum AC50 among active mc endpoints (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("minAc50Active")]
    public double? MinAc50Active { get; init; }

    /// <summary>
    /// Maximum AC50 among active mc endpoints (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("maxAc50Active")]
    public double? MaxAc50Active { get; init; }

    /// <summary>
    /// AC50 range as text min - max at 2 significant figures (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("rangeAc50")]
    public string? RangeAc50 { get; init; }

    /// <summary>
    /// Median AC50 among active mc endpoints, 2 significant figures (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("medianAc50")]
    public double? MedianAc50 { get; init; }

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
    /// Percent of collection endpoints screened (sc): tested/in_list x 100
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pctScreenedSc")]
    public double? PctScreenedSc { get; init; }

    /// <summary>
    /// Analytical QC call for the substance sample (pass or caution)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("representativeQuality")]
    public string? RepresentativeQuality { get; init; }

    /// <summary>
    /// Analytical QC sample purity/stability grade at time 0
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("t0")]
    public string? T0 { get; init; }

    /// <summary>
    /// Analytical QC sample purity/stability grade at time 4
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("t4")]
    public string? T4 { get; init; }

    /// <summary>
    /// Analytical QC stability call comparing the t0 and t4 timepoints
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("stabilityOverTime")]
    public string? StabilityOverTime { get; init; }

    /// <summary>
    /// Free-text analytical QC annotation for the substance
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("annotation")]
    public string? Annotation { get; init; }

    /// <summary>
    /// Analytical QC flags for the substance sample
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("flags")]
    public string? Flags { get; init; }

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
