using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Detail projection of OPERA CERAPP/CoMPARA endpoint predictions (all fields including arrays)
/// </summary>
public record OperaCerappComparaEndpointDetailResponse
{
    /// <summary>
    /// Internal record identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// Chemical identifier (cichem_id)
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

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
    /// Molecule identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("moleculeId")]
    public long? MoleculeId { get; init; }

    /// <summary>
    /// InChI key
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("inchikey")]
    public string? Inchikey { get; init; }

    /// <summary>
    /// Original SMILES string
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("originalSmiles")]
    public string? OriginalSmiles { get; init; }

    /// <summary>
    /// Number of connected components
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("numConnectedComponents")]
    public int? NumConnectedComponents { get; init; }

    /// <summary>
    /// Canonical QSAR-ready structure
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("canonicalQsarr")]
    public string? CanonicalQsarr { get; init; }

    /// <summary>
    /// InChI code QSAR-ready
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("inchiCodeQsarr")]
    public string? InchiCodeQsarr { get; init; }

    /// <summary>
    /// InChI key QSAR-ready
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("inchiKeyQsarr")]
    public string? InchiKeyQsarr { get; init; }

    /// <summary>
    /// Salt or solvent information
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("saltSolvent")]
    public string? SaltSolvent { get; init; }

    /// <summary>
    /// Salt or solvent identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("saltSolventId")]
    public int? SaltSolventId { get; init; }

    /// <summary>
    /// QSAR-ready flag
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("isQsarReady")]
    public bool? IsQsarReady { get; init; }

    /// <summary>
    /// Discard error message
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("discardError")]
    public string? DiscardError { get; init; }

    /// <summary>
    /// Monoisotopic mass
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("monoisotopicMass")]
    public double? MonoisotopicMass { get; init; }

    /// <summary>
    /// Average mass
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("averageMass")]
    public double? AverageMass { get; init; }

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
    public string Projection { get; private init; } = "detail";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(OperaCerappComparaEndpointDetailResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Id.ValueEquals(other.Id)
            && CichemId.ValueEquals(other.CichemId)
            && ModelType.ValueEquals(other.ModelType)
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
            && MoleculeId.ValueEquals(other.MoleculeId)
            && Inchikey.ValueEquals(other.Inchikey)
            && OriginalSmiles.ValueEquals(other.OriginalSmiles)
            && NumConnectedComponents.ValueEquals(other.NumConnectedComponents)
            && CanonicalQsarr.ValueEquals(other.CanonicalQsarr)
            && InchiCodeQsarr.ValueEquals(other.InchiCodeQsarr)
            && InchiKeyQsarr.ValueEquals(other.InchiKeyQsarr)
            && SaltSolvent.ValueEquals(other.SaltSolvent)
            && SaltSolventId.ValueEquals(other.SaltSolventId)
            && IsQsarReady.ValueEquals(other.IsQsarReady)
            && DiscardError.ValueEquals(other.DiscardError)
            && MonoisotopicMass.ValueEquals(other.MonoisotopicMass)
            && AverageMass.ValueEquals(other.AverageMass)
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
        hash.AddValue(CichemId);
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
        hash.AddValue(MoleculeId);
        hash.AddValue(Inchikey);
        hash.AddValue(OriginalSmiles);
        hash.AddValue(NumConnectedComponents);
        hash.AddValue(CanonicalQsarr);
        hash.AddValue(InchiCodeQsarr);
        hash.AddValue(InchiKeyQsarr);
        hash.AddValue(SaltSolvent);
        hash.AddValue(SaltSolventId);
        hash.AddValue(IsQsarReady);
        hash.AddValue(DiscardError);
        hash.AddValue(MonoisotopicMass);
        hash.AddValue(AverageMass);
        hash.AddValue(ExportDate);
        hash.AddValue(DataVersion);
        hash.AddValue(Projection);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
