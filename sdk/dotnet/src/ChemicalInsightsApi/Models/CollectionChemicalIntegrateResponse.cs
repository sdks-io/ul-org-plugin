using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Chemical summary row for integrating a collection's chemicals, drawn from the chemical details data
/// </summary>
public record CollectionChemicalIntegrateResponse
{
    /// <summary>
    /// Database ID for chemical (internal)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chemicalId")]
    public int? ChemicalId { get; init; }

    /// <summary>
    /// PubChem compound identifier (CID)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pubchemCid")]
    public int? PubchemCid { get; init; }

    /// <summary>
    /// Formatted checksum string ID for chemical
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// DSSTox substance identifier (DTXSID)
    /// </summary>
    [JsonPropertyName("dtxsid")]
    public required string Dtxsid
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Primary name of the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("primaryName")]
    public string? PrimaryName { get; init; }

    /// <summary>
    /// CAS Registry Number of the chemical
    /// </summary>
    [JsonPropertyName("casrn")]
    public required string Casrn
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Systematic name of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("systematicName")]
    public string? SystematicName { get; init; }

    /// <summary>
    /// InChIKey of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("inchikey")]
    public string? Inchikey { get; init; }

    /// <summary>
    /// SMILES representation of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("smiles")]
    public string? Smiles { get; init; }

    /// <summary>
    /// QC level name for the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("qcLevelName")]
    public string? QcLevelName { get; init; }

    /// <summary>
    /// QC level description for the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("qcLevelDescription")]
    public string? QcLevelDescription { get; init; }

    /// <summary>
    /// Date of export
    /// </summary>
    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    /// <summary>
    /// Version of the data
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
