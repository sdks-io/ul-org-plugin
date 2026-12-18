using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Sample summary detailed response with all available fields
/// </summary>
public record SampleSummaryDetailResponse
{
    /// <summary>
    /// Unique identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// Chemical identifier
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// DSSTox substance identifier
    /// </summary>
    [JsonPropertyName("dtxsid")]
    public required string Dtxsid
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Reported chemical name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedChemicalName")]
    public string? ReportedChemicalName { get; init; }

    /// <summary>
    /// Reported CASRN
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedCasrn")]
    public string? ReportedCasrn { get; init; }

    /// <summary>
    /// Reported medium
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedMedium")]
    public string? ReportedMedium { get; init; }

    /// <summary>
    /// Reported species
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedSpecies")]
    public string? ReportedSpecies { get; init; }

    /// <summary>
    /// Harmonized medium classification
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("harmonizedMedium")]
    public string? HarmonizedMedium { get; init; }

    /// <summary>
    /// Number of detections
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("detectionCount")]
    public int? DetectionCount { get; init; }

    /// <summary>
    /// Number of measurements
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("measurementCount")]
    public int? MeasurementCount { get; init; }

    /// <summary>
    /// Full source name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("fullSourceName")]
    public string? FullSourceName { get; init; }

    /// <summary>
    /// Short source name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("shortSourceName")]
    public string? ShortSourceName { get; init; }

    /// <summary>
    /// Source description
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sourceDescription")]
    public string? SourceDescription { get; init; }

    /// <summary>
    /// Export timestamp
    /// </summary>
    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    /// <summary>
    /// Data version
    /// </summary>
    [JsonPropertyName("dataVersion")]
    public required string DataVersion
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "detail";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
