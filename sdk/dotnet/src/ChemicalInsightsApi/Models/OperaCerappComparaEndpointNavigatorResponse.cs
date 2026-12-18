using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Cipher projection of OPERA CERAPP/CoMPARA endpoint predictions (optimized for Navigator UI)
/// </summary>
public record OperaCerappComparaEndpointNavigatorResponse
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
    public int? Prediction { get; init; }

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
    /// Array of CAS neighbor identifiers
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("casNeighbors")]
    public IReadOnlyList<string>? CasNeighbors { get; init; }

    /// <summary>
    /// Array of InChI key neighbor identifiers
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("inchiKeyNeighbors")]
    public IReadOnlyList<string>? InchiKeyNeighbors { get; init; }

    /// <summary>
    /// Array of DTXSID neighbor identifiers
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("dtxsidNeighbors")]
    public IReadOnlyList<string>? DtxsidNeighbors { get; init; }

    /// <summary>
    /// Array of experimental neighbor values
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("expNeighbors")]
    public IReadOnlyList<string>? ExpNeighbors { get; init; }

    /// <summary>
    /// Array of prediction neighbor values
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("predNeighbors")]
    public IReadOnlyList<string>? PredNeighbors { get; init; }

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
    public string Projection { get; private init; } = "cipher-compara";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(OperaCerappComparaEndpointNavigatorResponse? other)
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
            && AdFlag.ValueEquals(other.AdFlag)
            && AdIndex.ValueEquals(other.AdIndex)
            && ConfIndex.ValueEquals(other.ConfIndex)
            && OperaVersion.ValueEquals(other.OperaVersion)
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
        hash.AddValue(AdFlag);
        hash.AddValue(AdIndex);
        hash.AddValue(ConfIndex);
        hash.AddValue(OperaVersion);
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
