using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Cancer potency assessment record with its derived in vivo summary records for the cancer potency projection
/// </summary>
public record AssessmentCancerPotency
{
    /// <summary>
    /// Autoincrement unique record identifier column
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; init; }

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
    /// Chemical Insights Unique Chemical ID
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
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
    /// Assessment value name full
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
    /// Assessment value type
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
    /// Study category based on exposure duration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("studyType")]
    public string? StudyType { get; init; }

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
    /// A group of records within a source that are from the same study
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
    /// Report year
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportYear")]
    public string? ReportYear { get; init; }

    /// <summary>
    /// Autoincremented database identifier for the cancer potency assessment record
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("tamdbId")]
    public int? TamdbId { get; init; }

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
    /// Population
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("population")]
    public string? Population { get; init; }

    /// <summary>
    /// Total uncertainty factor
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("totalUncertaintyFactor")]
    public string? TotalUncertaintyFactor { get; init; }

    /// <summary>
    /// Related tamdb_id from cancer assessment used to derive in vivo records
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("tamdbIdC")]
    public int? TamdbIdC { get; init; }

    /// <summary>
    /// Derived in vivo summary records. Empty when no related in vivo records exist (tamdb_id_c is null).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("inVivo")]
    public IReadOnlyList<AssessmentCancerPotencyInVivo>? InVivo { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(AssessmentCancerPotency? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Id.ValueEquals(other.Id)
            && DataVersion.ValueEquals(other.DataVersion)
            && CichemId.ValueEquals(other.CichemId)
            && Dtxsid.ValueEquals(other.Dtxsid)
            && Source.ValueEquals(other.Source)
            && SubSource.ValueEquals(other.SubSource)
            && AssessmentValueNameFull.ValueEquals(other.AssessmentValueNameFull)
            && AssessmentValueNameAbbreviated.ValueEquals(other.AssessmentValueNameAbbreviated)
            && AssessmentValueDetails.ValueEquals(other.AssessmentValueDetails)
            && AssessmentValueNameAdjustment.ValueEquals(other.AssessmentValueNameAdjustment)
            && AssessmentValueNameCategory.ValueEquals(other.AssessmentValueNameCategory)
            && AssessmentValueType.ValueEquals(other.AssessmentValueType)
            && AssessmentValue.ValueEquals(other.AssessmentValue)
            && AssessmentUnits.ValueEquals(other.AssessmentUnits)
            && StudyType.ValueEquals(other.StudyType)
            && DurationValue.ValueEquals(other.DurationValue)
            && DurationUnits.ValueEquals(other.DurationUnits)
            && DurationDays.ValueEquals(other.DurationDays)
            && ExposureRoute.ValueEquals(other.ExposureRoute)
            && Media.ValueEquals(other.Media)
            && StudyGroup.ValueEquals(other.StudyGroup)
            && Citation.ValueEquals(other.Citation)
            && ReportYear.ValueEquals(other.ReportYear)
            && TamdbId.ValueEquals(other.TamdbId)
            && SourceUrl.ValueEquals(other.SourceUrl)
            && SubsourceUrl.ValueEquals(other.SubsourceUrl)
            && StoredSourceRecord.ValueEquals(other.StoredSourceRecord)
            && Population.ValueEquals(other.Population)
            && TotalUncertaintyFactor.ValueEquals(other.TotalUncertaintyFactor)
            && TamdbIdC.ValueEquals(other.TamdbIdC)
            && InVivo.ValueEquals(other.InVivo)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(Id);
        hash.AddValue(DataVersion);
        hash.AddValue(CichemId);
        hash.AddValue(Dtxsid);
        hash.AddValue(Source);
        hash.AddValue(SubSource);
        hash.AddValue(AssessmentValueNameFull);
        hash.AddValue(AssessmentValueNameAbbreviated);
        hash.AddValue(AssessmentValueDetails);
        hash.AddValue(AssessmentValueNameAdjustment);
        hash.AddValue(AssessmentValueNameCategory);
        hash.AddValue(AssessmentValueType);
        hash.AddValue(AssessmentValue);
        hash.AddValue(AssessmentUnits);
        hash.AddValue(StudyType);
        hash.AddValue(DurationValue);
        hash.AddValue(DurationUnits);
        hash.AddValue(DurationDays);
        hash.AddValue(ExposureRoute);
        hash.AddValue(Media);
        hash.AddValue(StudyGroup);
        hash.AddValue(Citation);
        hash.AddValue(ReportYear);
        hash.AddValue(TamdbId);
        hash.AddValue(SourceUrl);
        hash.AddValue(SubsourceUrl);
        hash.AddValue(StoredSourceRecord);
        hash.AddValue(Population);
        hash.AddValue(TotalUncertaintyFactor);
        hash.AddValue(TamdbIdC);
        hash.AddValue(InVivo);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
