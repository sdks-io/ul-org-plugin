using System;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// HTPP POD detail response
/// </summary>
public record HtppPodDetailResponse
{
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("profileSeriesId")]
    public int? ProfileSeriesId { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("profileMetricId")]
    public int? ProfileMetricId { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("profileStudyId")]
    public int? ProfileStudyId { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("profileChemSampleId")]
    public int? ProfileChemSampleId { get; init; }

    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("studyType")]
    public string? StudyType { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("species")]
    public string? Species { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cellType")]
    public string? CellType { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isDisplayed")]
    public bool? IsDisplayed { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pod")]
    public double? Pod { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isActive")]
    public bool? IsActive { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("metricName")]
    public string? MetricName { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("metricTitle")]
    public string? MetricTitle { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("seriesName")]
    public string? SeriesName { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("profileSeriesName")]
    public string? ProfileSeriesName { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("trtCond")]
    public string? TrtCond { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("expLower")]
    public double? ExpLower { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("expUpper")]
    public double? ExpUpper { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("expUnit")]
    public string? ExpUnit { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("expN")]
    public int? ExpN { get; init; }

    /// <summary>
    /// Exposure values as JSON; structure varies by source
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("expAll")]
    public JsonElement? ExpAll { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ctrlType")]
    public string? CtrlType { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isRef")]
    public bool? IsRef { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pgId")]
    public string? PgId { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("blockId")]
    public string? BlockId { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isEnvSample")]
    public bool? IsEnvSample { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isMixture")]
    public bool? IsMixture { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("spid")]
    public string? Spid { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("solvent")]
    public string? Solvent { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("studyName")]
    public string? StudyName { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("studyTitle")]
    public string? StudyTitle { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("studySource")]
    public string? StudySource { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("minCategoryName")]
    public string? MinCategoryName { get; init; }

    /// <summary>
    /// Extended point-of-departure data as JSON; structure varies by source
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("podExt")]
    public JsonElement? PodExt { get; init; }

    /// <summary>
    /// Data dictionary for the extra fields in podExt
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("metricDict")]
    public JsonElement? MetricDict { get; init; }

    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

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

    public virtual bool Equals(HtppPodDetailResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Id.ValueEquals(other.Id)
            && ProfileSeriesId.ValueEquals(other.ProfileSeriesId)
            && ProfileMetricId.ValueEquals(other.ProfileMetricId)
            && ProfileStudyId.ValueEquals(other.ProfileStudyId)
            && ProfileChemSampleId.ValueEquals(other.ProfileChemSampleId)
            && CichemId.ValueEquals(other.CichemId)
            && StudyType.ValueEquals(other.StudyType)
            && Species.ValueEquals(other.Species)
            && CellType.ValueEquals(other.CellType)
            && IsDisplayed.ValueEquals(other.IsDisplayed)
            && Pod.ValueEquals(other.Pod)
            && IsActive.ValueEquals(other.IsActive)
            && MetricName.ValueEquals(other.MetricName)
            && MetricTitle.ValueEquals(other.MetricTitle)
            && SeriesName.ValueEquals(other.SeriesName)
            && ProfileSeriesName.ValueEquals(other.ProfileSeriesName)
            && TrtCond.ValueEquals(other.TrtCond)
            && ExpLower.ValueEquals(other.ExpLower)
            && ExpUpper.ValueEquals(other.ExpUpper)
            && ExpUnit.ValueEquals(other.ExpUnit)
            && ExpN.ValueEquals(other.ExpN)
            && ExpAll.ValueEquals(other.ExpAll)
            && CtrlType.ValueEquals(other.CtrlType)
            && IsRef.ValueEquals(other.IsRef)
            && PgId.ValueEquals(other.PgId)
            && BlockId.ValueEquals(other.BlockId)
            && IsEnvSample.ValueEquals(other.IsEnvSample)
            && IsMixture.ValueEquals(other.IsMixture)
            && Spid.ValueEquals(other.Spid)
            && Solvent.ValueEquals(other.Solvent)
            && StudyName.ValueEquals(other.StudyName)
            && StudyTitle.ValueEquals(other.StudyTitle)
            && StudySource.ValueEquals(other.StudySource)
            && MinCategoryName.ValueEquals(other.MinCategoryName)
            && PodExt.ValueEquals(other.PodExt)
            && MetricDict.ValueEquals(other.MetricDict)
            && ExportDate.ValueEquals(other.ExportDate)
            && DataVersion.ValueEquals(other.DataVersion)
            && Projection.ValueEquals(other.Projection)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(Id);
        hash.AddValue(ProfileSeriesId);
        hash.AddValue(ProfileMetricId);
        hash.AddValue(ProfileStudyId);
        hash.AddValue(ProfileChemSampleId);
        hash.AddValue(CichemId);
        hash.AddValue(StudyType);
        hash.AddValue(Species);
        hash.AddValue(CellType);
        hash.AddValue(IsDisplayed);
        hash.AddValue(Pod);
        hash.AddValue(IsActive);
        hash.AddValue(MetricName);
        hash.AddValue(MetricTitle);
        hash.AddValue(SeriesName);
        hash.AddValue(ProfileSeriesName);
        hash.AddValue(TrtCond);
        hash.AddValue(ExpLower);
        hash.AddValue(ExpUpper);
        hash.AddValue(ExpUnit);
        hash.AddValue(ExpN);
        hash.AddValue(ExpAll);
        hash.AddValue(CtrlType);
        hash.AddValue(IsRef);
        hash.AddValue(PgId);
        hash.AddValue(BlockId);
        hash.AddValue(IsEnvSample);
        hash.AddValue(IsMixture);
        hash.AddValue(Spid);
        hash.AddValue(Solvent);
        hash.AddValue(StudyName);
        hash.AddValue(StudyTitle);
        hash.AddValue(StudySource);
        hash.AddValue(MinCategoryName);
        hash.AddValue(PodExt);
        hash.AddValue(MetricDict);
        hash.AddValue(ExportDate);
        hash.AddValue(DataVersion);
        hash.AddValue(Projection);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
