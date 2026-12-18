using System;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// HTTR signature detail response
/// </summary>
public record HttrSignatureDetailResponse
{
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("httrSignatureId")]
    public int? HttrSignatureId { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("profileSeriesId")]
    public int? ProfileSeriesId { get; init; }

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
    [JsonPropertyName("spid")]
    public string? Spid { get; init; }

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
    [JsonPropertyName("sigName")]
    public string? SigName { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("target")]
    public string? Target { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("hitcall")]
    public double? Hitcall { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("fitMethod")]
    public string? FitMethod { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("topOverCutoff")]
    public double? TopOverCutoff { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmd")]
    public double? Bmd { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmdl")]
    public double? Bmdl { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmdu")]
    public double? Bmdu { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmr")]
    public double? Bmr { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ac50")]
    public double? Ac50 { get; init; }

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
    [JsonPropertyName("sigDesc")]
    public string? SigDesc { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sigSource")]
    public string? SigSource { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("subSource")]
    public string? SubSource { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isDirected")]
    public bool? IsDirected { get; init; }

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
    [JsonPropertyName("isInVitro")]
    public bool? IsInVitro { get; init; }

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

    public virtual bool Equals(HttrSignatureDetailResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Id.ValueEquals(other.Id)
            && HttrSignatureId.ValueEquals(other.HttrSignatureId)
            && ProfileSeriesId.ValueEquals(other.ProfileSeriesId)
            && ProfileStudyId.ValueEquals(other.ProfileStudyId)
            && ProfileChemSampleId.ValueEquals(other.ProfileChemSampleId)
            && CichemId.ValueEquals(other.CichemId)
            && Spid.ValueEquals(other.Spid)
            && Species.ValueEquals(other.Species)
            && CellType.ValueEquals(other.CellType)
            && IsDisplayed.ValueEquals(other.IsDisplayed)
            && SigName.ValueEquals(other.SigName)
            && Target.ValueEquals(other.Target)
            && Hitcall.ValueEquals(other.Hitcall)
            && FitMethod.ValueEquals(other.FitMethod)
            && TopOverCutoff.ValueEquals(other.TopOverCutoff)
            && Bmd.ValueEquals(other.Bmd)
            && Bmdl.ValueEquals(other.Bmdl)
            && Bmdu.ValueEquals(other.Bmdu)
            && Bmr.ValueEquals(other.Bmr)
            && Ac50.ValueEquals(other.Ac50)
            && SeriesName.ValueEquals(other.SeriesName)
            && ProfileSeriesName.ValueEquals(other.ProfileSeriesName)
            && TrtCond.ValueEquals(other.TrtCond)
            && ExpLower.ValueEquals(other.ExpLower)
            && ExpUpper.ValueEquals(other.ExpUpper)
            && ExpUnit.ValueEquals(other.ExpUnit)
            && ExpN.ValueEquals(other.ExpN)
            && ExpAll.ValueEquals(other.ExpAll)
            && CtrlType.ValueEquals(other.CtrlType)
            && SigDesc.ValueEquals(other.SigDesc)
            && SigSource.ValueEquals(other.SigSource)
            && SubSource.ValueEquals(other.SubSource)
            && IsDirected.ValueEquals(other.IsDirected)
            && IsRef.ValueEquals(other.IsRef)
            && PgId.ValueEquals(other.PgId)
            && BlockId.ValueEquals(other.BlockId)
            && IsEnvSample.ValueEquals(other.IsEnvSample)
            && IsMixture.ValueEquals(other.IsMixture)
            && Solvent.ValueEquals(other.Solvent)
            && StudyName.ValueEquals(other.StudyName)
            && StudyTitle.ValueEquals(other.StudyTitle)
            && StudySource.ValueEquals(other.StudySource)
            && IsInVitro.ValueEquals(other.IsInVitro)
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
        hash.AddValue(HttrSignatureId);
        hash.AddValue(ProfileSeriesId);
        hash.AddValue(ProfileStudyId);
        hash.AddValue(ProfileChemSampleId);
        hash.AddValue(CichemId);
        hash.AddValue(Spid);
        hash.AddValue(Species);
        hash.AddValue(CellType);
        hash.AddValue(IsDisplayed);
        hash.AddValue(SigName);
        hash.AddValue(Target);
        hash.AddValue(Hitcall);
        hash.AddValue(FitMethod);
        hash.AddValue(TopOverCutoff);
        hash.AddValue(Bmd);
        hash.AddValue(Bmdl);
        hash.AddValue(Bmdu);
        hash.AddValue(Bmr);
        hash.AddValue(Ac50);
        hash.AddValue(SeriesName);
        hash.AddValue(ProfileSeriesName);
        hash.AddValue(TrtCond);
        hash.AddValue(ExpLower);
        hash.AddValue(ExpUpper);
        hash.AddValue(ExpUnit);
        hash.AddValue(ExpN);
        hash.AddValue(ExpAll);
        hash.AddValue(CtrlType);
        hash.AddValue(SigDesc);
        hash.AddValue(SigSource);
        hash.AddValue(SubSource);
        hash.AddValue(IsDirected);
        hash.AddValue(IsRef);
        hash.AddValue(PgId);
        hash.AddValue(BlockId);
        hash.AddValue(IsEnvSample);
        hash.AddValue(IsMixture);
        hash.AddValue(Solvent);
        hash.AddValue(StudyName);
        hash.AddValue(StudyTitle);
        hash.AddValue(StudySource);
        hash.AddValue(IsInVitro);
        hash.AddValue(ExportDate);
        hash.AddValue(DataVersion);
        hash.AddValue(Projection);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
