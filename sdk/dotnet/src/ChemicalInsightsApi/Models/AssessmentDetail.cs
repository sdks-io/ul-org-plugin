using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Full hazard assessment projection
/// </summary>
public record AssessmentDetail
{
    /// <summary>
    /// Autoincrement unique record identifier column
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; init; }

    /// <summary>
    /// Date when data was exported from database version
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

    /// <summary>
    /// DSSTox generic substance ID
    /// </summary>
    [JsonPropertyName("dtxsid")]
    public required string Dtxsid
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Chemical Insights Unique Chemical ID
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Originator of source data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("source")]
    public string? Source { get; init; }

    /// <summary>
    /// Originator subgroup of source data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("subSource")]
    public string? SubSource { get; init; }

    /// <summary>
    /// TBD
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assessmentValueNameFull")]
    public string? AssessmentValueNameFull { get; init; }

    /// <summary>
    /// Effect level type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assessmentValueNameAbbreviated")]
    public string? AssessmentValueNameAbbreviated { get; init; }

    /// <summary>
    /// Effect level subtype
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assessmentValueDetails")]
    public string? AssessmentValueDetails { get; init; }

    /// <summary>
    /// Adjustment applied to the assessment value name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assessmentValueNameAdjustment")]
    public string? AssessmentValueNameAdjustment { get; init; }

    /// <summary>
    /// Category of the assessment value name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assessmentValueNameCategory")]
    public string? AssessmentValueNameCategory { get; init; }

    /// <summary>
    /// TBD
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assessmentValueType")]
    public string? AssessmentValueType { get; init; }

    /// <summary>
    /// Numeric value of the record, corresponding to the toxval_type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assessmentValue")]
    public double? AssessmentValue { get; init; }

    /// <summary>
    /// Units of the numeric value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assessmentUnits")]
    public string? AssessmentUnits { get; init; }

    /// <summary>
    /// Numeric length of exposure duration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("durationValue")]
    public double? DurationValue { get; init; }

    /// <summary>
    /// Units of the numeric exposure duration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("durationUnits")]
    public string? DurationUnits { get; init; }

    /// <summary>
    /// Exposure duration expressed in days
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("durationDays")]
    public double? DurationDays { get; init; }

    /// <summary>
    /// Exposure route to the test chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exposureRoute")]
    public string? ExposureRoute { get; init; }

    /// <summary>
    /// Test chemical vehicle
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("media")]
    public string? Media { get; init; }

    /// <summary>
    /// A group of records within a source that are from the same study, based on study parameters like chemical identifiers, study type, exposure, study duration, and reference information
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("studyGroup")]
    public string? StudyGroup { get; init; }

    /// <summary>
    /// Long form of the reference
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("citation")]
    public string? Citation { get; init; }

    /// <summary>
    /// The reference Digital Object Identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("doi")]
    public string? Doi { get; init; }

    /// <summary>
    /// Report year
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportYear")]
    public string? ReportYear { get; init; }

    /// <summary>
    /// Unique identifier for a record based on select record field values
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sourceHash")]
    public string? SourceHash { get; init; }

    /// <summary>
    /// URL for the source
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sourceUrl")]
    public string? SourceUrl { get; init; }

    /// <summary>
    /// URL for the subsource
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("subsourceUrl")]
    public string? SubsourceUrl { get; init; }

    /// <summary>
    /// Clowder document link
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("storedSourceRecord")]
    public string? StoredSourceRecord { get; init; }

    /// <summary>
    /// Tag for if the document is where the record was extracted (various) or an additional reference document ("origin")
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("recordSourceLevel")]
    public string? RecordSourceLevel { get; init; }

    /// <summary>
    /// The year in which the observation was made
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("studyYear")]
    public string? StudyYear { get; init; }

    /// <summary>
    /// TBD
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("population")]
    public string? Population { get; init; }

    /// <summary>
    /// TBD
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("totalUncertaintyFactor")]
    public string? TotalUncertaintyFactor { get; init; }

    /// <summary>
    /// PubMed identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pmid")]
    public string? Pmid { get; init; }

    /// <summary>
    /// Study category based on exposure duration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("studyType")]
    public string? StudyType { get; init; }

    /// <summary>
    /// Autoincremented database identifier for the assessment record in TAMDB
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("tamdbId")]
    public int? TamdbId { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
