using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Chemical collections data from CIIW Chemistry (cichem_views.mv_collections)
/// </summary>
public record ChemicalCollectionCatalogStandardResponse
{
    /// <summary>
    /// Database primary key for the collection
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// Short name for collection
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("name")]
    public string? Name { get; init; }

    /// <summary>
    /// Collection description
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("description")]
    public string? Description { get; init; }

    /// <summary>
    /// Number of chemicals in collection
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chemicalCount")]
    public long? ChemicalCount { get; init; }

    /// <summary>
    /// Collection reference URL
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("referenceUrl")]
    public string? ReferenceUrl { get; init; }

    /// <summary>
    /// Date of last metadata update
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("updatedAt")]
    public DateTimeOffset? UpdatedAt { get; init; }

    /// <summary>
    /// Date of creation
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("createdAt")]
    public DateTimeOffset? CreatedAt { get; init; }

    /// <summary>
    /// Collection display weight (higher weight = higher importance)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("weight")]
    public double? Weight { get; init; }

    /// <summary>
    /// Collection identifier stored in the collection_id column
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("collectionId")]
    public long? CollectionId { get; init; }

    /// <summary>
    /// Projection discriminator identifying this response variant
    /// </summary>
    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "standard";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
