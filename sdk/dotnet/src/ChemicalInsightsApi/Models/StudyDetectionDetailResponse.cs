using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Study detection detailed response with all available fields including location, detection limits, and references
/// </summary>
public record StudyDetectionDetailResponse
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
    /// Reported population
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedPopulation")]
    public string? ReportedPopulation { get; init; }

    /// <summary>
    /// Reported subpopulation
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedSubpopulation")]
    public string? ReportedSubpopulation { get; init; }

    /// <summary>
    /// Harmonized medium classification
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("harmonizedMedium")]
    public string? HarmonizedMedium { get; init; }

    /// <summary>
    /// Chemical study group identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chemicalStudygroupId")]
    public string? ChemicalStudygroupId { get; init; }

    /// <summary>
    /// Reported statistic type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedStatistic")]
    public string? ReportedStatistic { get; init; }

    /// <summary>
    /// Reported result value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedResult")]
    public string? ReportedResult { get; init; }

    /// <summary>
    /// Reported units
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedUnits")]
    public string? ReportedUnits { get; init; }

    /// <summary>
    /// Reported dates
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedDates")]
    public string? ReportedDates { get; init; }

    /// <summary>
    /// Study years
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("years")]
    public string? Years { get; init; }

    /// <summary>
    /// Cleaned/standardized units
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cleanedUnits")]
    public string? CleanedUnits { get; init; }

    /// <summary>
    /// Limit of quantification
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("loq")]
    public string? Loq { get; init; }

    /// <summary>
    /// Limit of detection
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("lod")]
    public string? Lod { get; init; }

    /// <summary>
    /// Sample size
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedN")]
    public int? ReportedN { get; init; }

    /// <summary>
    /// Number of detections
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedNumDetects")]
    public int? ReportedNumDetects { get; init; }

    /// <summary>
    /// Detection rate
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedDetectRate")]
    public string? ReportedDetectRate { get; init; }

    /// <summary>
    /// Detection note
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("detectNote")]
    public string? DetectNote { get; init; }

    /// <summary>
    /// Detection flag (0=not detected, 1=detected)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("detected")]
    public int? Detected { get; init; }

    /// <summary>
    /// Reported location
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedLocation")]
    public string? ReportedLocation { get; init; }

    /// <summary>
    /// Country
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("country")]
    public string? Country { get; init; }

    /// <summary>
    /// State or province
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("stateOrProvince")]
    public string? StateOrProvince { get; init; }

    /// <summary>
    /// Reported reference
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedReference")]
    public string? ReportedReference { get; init; }

    /// <summary>
    /// Reported link/URL
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedLink")]
    public string? ReportedLink { get; init; }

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
