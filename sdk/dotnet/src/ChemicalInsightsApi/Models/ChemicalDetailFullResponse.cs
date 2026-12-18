using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Core chemical and compound data from CIIW chemistry (dp.dp_chemical_details)
/// </summary>
public record ChemicalDetailFullResponse
{
    /// <summary>
    /// Data Platform surrogate key
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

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
    /// Formatted checksum string ID for compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cicompId")]
    public string? CicompId { get; init; }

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
    /// DSSTox compound identifier (DTXCID)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("dtxcid")]
    public string? Dtxcid { get; init; }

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
    /// ChEMBL identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chemblId")]
    public string? ChemblId { get; init; }

    /// <summary>
    /// Primary name of the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("primaryName")]
    public string? PrimaryName { get; init; }

    /// <summary>
    /// Systematic name of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("systematicName")]
    public string? SystematicName { get; init; }

    /// <summary>
    /// Molecular formula of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("molFormula")]
    public string? MolFormula { get; init; }

    /// <summary>
    /// Monoisotopic mass of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("monoisotopicMass")]
    public double? MonoisotopicMass { get; init; }

    /// <summary>
    /// Average mass of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("averageMass")]
    public double? AverageMass { get; init; }

    /// <summary>
    /// SMILES representation of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("smiles")]
    public string? Smiles { get; init; }

    /// <summary>
    /// InChIKey of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("inchikey")]
    public string? Inchikey { get; init; }

    /// <summary>
    /// InChI string of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("inchi")]
    public string? Inchi { get; init; }

    /// <summary>
    /// Molfile (V3000) of the compound (nullable)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("molfile")]
    public string? Molfile { get; init; }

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
    /// QC level weight for the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("qcLevelWeight")]
    public double? QcLevelWeight { get; init; }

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
