using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Extended chemical identifier data from CIIW chemistry (cichem_views.mv_chemical_identifiers)
/// </summary>
public record ChemicalIdentifierFullResponse
{
    /// <summary>
    /// Data Platform surrogate key
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// Database ID for chemical (internal, FK to mv_chemical_compounds.id)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chemicalId")]
    public long? ChemicalId { get; init; }

    /// <summary>
    /// Name of identifier type (e.g., DTXSID, DTXCID, PubChem CID)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("typeName")]
    public string? TypeName { get; init; }

    /// <summary>
    /// Description of identifier type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("typeDescription")]
    public string? TypeDescription { get; init; }

    /// <summary>
    /// Sort order of identifier type (ascending, lower first)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("typeSortOrder")]
    public int? TypeSortOrder { get; init; }

    /// <summary>
    /// Display value in header links
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("displayInHeaderLinks")]
    public bool? DisplayInHeaderLinks { get; init; }

    /// <summary>
    /// Display value in synonyms list
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("displayInSynonymsList")]
    public bool? DisplayInSynonymsList { get; init; }

    /// <summary>
    /// Display value as an individual entry in the identifiers widget
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("displayAsIndividual")]
    public bool? DisplayAsIndividual { get; init; }

    /// <summary>
    /// Chemical identifier value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("value")]
    public string? Value { get; init; }

    /// <summary>
    /// The substituted URL for this identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("url")]
    public string? Url { get; init; }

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
    /// Projection discriminator identifying this response variant
    /// </summary>
    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "full";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
