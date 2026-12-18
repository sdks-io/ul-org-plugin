using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Collection-chemical link from cichem_views.mv_collection_chemicals enriched with chemical details (chemicaldetails projection). Junction table for collection-chemical relationships from CIIW Chemistry
/// </summary>
public record CollectionChemicalDetailsResponse
{
    /// <summary>
    /// Data Platform surrogate key
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// Database ID for collection (FK to mv_collections.id)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("collectionId")]
    public long? CollectionId { get; init; }

    /// <summary>
    /// Database ID for chemical (FK to mv_chemical_compounds.id)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chemicalId")]
    public long? ChemicalId { get; init; }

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

    /// <summary>
    /// Database ID for chemical (internal), from the chemical details
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chemicalIdentifierId")]
    public int? ChemicalIdentifierId { get; init; }

    /// <summary>
    /// Primary name of the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chemicalPrimaryName")]
    public string? ChemicalPrimaryName { get; init; }

    /// <summary>
    /// CAS Registry Number of the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chemicalCasrn")]
    public string? ChemicalCasrn { get; init; }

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
    /// Projection discriminator identifying this response variant
    /// </summary>
    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "chemicaldetails";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
