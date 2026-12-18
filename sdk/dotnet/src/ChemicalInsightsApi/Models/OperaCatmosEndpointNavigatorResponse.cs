using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Cipher projection of OPERA CatMOS endpoint predictions (optimized for Navigator UI)
/// </summary>
public record OperaCatmosEndpointNavigatorResponse
{
    /// <summary>
    /// Model type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("modelType")]
    public string? ModelType { get; init; }

    /// <summary>
    /// Model name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("model")]
    public string? Model { get; init; }

    /// <summary>
    /// Endpoint name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("endpoint")]
    public string? Endpoint { get; init; }

    /// <summary>
    /// Mode
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mode")]
    public string? Mode { get; init; }

    /// <summary>
    /// Prediction value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("prediction")]
    public double? Prediction { get; init; }

    /// <summary>
    /// Prediction type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("predictionType")]
    public string? PredictionType { get; init; }

    /// <summary>
    /// Applicability domain reliability
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("adReliability")]
    public string? AdReliability { get; init; }

    /// <summary>
    /// LD50 range
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ld50Range")]
    public string? Ld50Range { get; init; }

    /// <summary>
    /// LD50 lower bound
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ld50Lower")]
    public double? Ld50Lower { get; init; }

    /// <summary>
    /// LD50 upper bound
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ld50Upper")]
    public double? Ld50Upper { get; init; }

    /// <summary>
    /// Applicability domain flag
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("adFlag")]
    public bool? AdFlag { get; init; }

    /// <summary>
    /// Applicability domain index
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("adIndex")]
    public double? AdIndex { get; init; }

    /// <summary>
    /// Confidence index
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("confIndex")]
    public double? ConfIndex { get; init; }

    /// <summary>
    /// OPERA version
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("operaVersion")]
    public string? OperaVersion { get; init; }

    /// <summary>
    /// VT prediction
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("vtPred")]
    public int? VtPred { get; init; }

    /// <summary>
    /// NT prediction
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ntPred")]
    public int? NtPred { get; init; }

    /// <summary>
    /// EPA prediction
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("epaPred")]
    public int? EpaPred { get; init; }

    /// <summary>
    /// GHS prediction
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ghsPred")]
    public int? GhsPred { get; init; }

    /// <summary>
    /// CAS neighbors array
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("casNeighbors")]
    public IReadOnlyList<string>? CasNeighbors { get; init; }

    /// <summary>
    /// InChI key neighbors array
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("inchiKeyNeighbors")]
    public IReadOnlyList<string>? InchiKeyNeighbors { get; init; }

    /// <summary>
    /// DTXSID neighbors array
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("dtxsidNeighbors")]
    public IReadOnlyList<string>? DtxsidNeighbors { get; init; }

    /// <summary>
    /// Experimental neighbors array
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("expNeighbors")]
    public IReadOnlyList<string>? ExpNeighbors { get; init; }

    /// <summary>
    /// Prediction neighbors array
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("predNeighbors")]
    public IReadOnlyList<double>? PredNeighbors { get; init; }

    /// <summary>
    /// Data export date (ISO-8601 timestamp)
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
    public string Projection { get; private init; } = "cipher-catmos";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(OperaCatmosEndpointNavigatorResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return ModelType.ValueEquals(other.ModelType)
            && Model.ValueEquals(other.Model)
            && Endpoint.ValueEquals(other.Endpoint)
            && Mode.ValueEquals(other.Mode)
            && Prediction.ValueEquals(other.Prediction)
            && PredictionType.ValueEquals(other.PredictionType)
            && AdReliability.ValueEquals(other.AdReliability)
            && Ld50Range.ValueEquals(other.Ld50Range)
            && Ld50Lower.ValueEquals(other.Ld50Lower)
            && Ld50Upper.ValueEquals(other.Ld50Upper)
            && AdFlag.ValueEquals(other.AdFlag)
            && AdIndex.ValueEquals(other.AdIndex)
            && ConfIndex.ValueEquals(other.ConfIndex)
            && OperaVersion.ValueEquals(other.OperaVersion)
            && VtPred.ValueEquals(other.VtPred)
            && NtPred.ValueEquals(other.NtPred)
            && EpaPred.ValueEquals(other.EpaPred)
            && GhsPred.ValueEquals(other.GhsPred)
            && CasNeighbors.ValueEquals(other.CasNeighbors)
            && InchiKeyNeighbors.ValueEquals(other.InchiKeyNeighbors)
            && DtxsidNeighbors.ValueEquals(other.DtxsidNeighbors)
            && ExpNeighbors.ValueEquals(other.ExpNeighbors)
            && PredNeighbors.ValueEquals(other.PredNeighbors)
            && ExportDate.ValueEquals(other.ExportDate)
            && DataVersion.ValueEquals(other.DataVersion)
            && Projection.ValueEquals(other.Projection)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(ModelType);
        hash.AddValue(Model);
        hash.AddValue(Endpoint);
        hash.AddValue(Mode);
        hash.AddValue(Prediction);
        hash.AddValue(PredictionType);
        hash.AddValue(AdReliability);
        hash.AddValue(Ld50Range);
        hash.AddValue(Ld50Lower);
        hash.AddValue(Ld50Upper);
        hash.AddValue(AdFlag);
        hash.AddValue(AdIndex);
        hash.AddValue(ConfIndex);
        hash.AddValue(OperaVersion);
        hash.AddValue(VtPred);
        hash.AddValue(NtPred);
        hash.AddValue(EpaPred);
        hash.AddValue(GhsPred);
        hash.AddValue(CasNeighbors);
        hash.AddValue(InchiKeyNeighbors);
        hash.AddValue(DtxsidNeighbors);
        hash.AddValue(ExpNeighbors);
        hash.AddValue(PredNeighbors);
        hash.AddValue(ExportDate);
        hash.AddValue(DataVersion);
        hash.AddValue(Projection);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
