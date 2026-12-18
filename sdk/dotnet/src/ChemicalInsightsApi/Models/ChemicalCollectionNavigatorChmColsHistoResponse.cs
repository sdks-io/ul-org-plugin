using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Chemistry navigator collection-type histogram bucket (cipher-chm-cols-histo projection): number of collections per collection tag (type)
/// </summary>
public record ChemicalCollectionNavigatorChmColsHistoResponse
{
    /// <summary>
    /// Name of tag (collection type); Unspecified groups collections with no domain tag
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("collectionType")]
    public string? CollectionType { get; init; }

    /// <summary>
    /// Description of tag
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("collectionTypeDescription")]
    public string? CollectionTypeDescription { get; init; }

    /// <summary>
    /// Weight of the collection tag (higher weight = higher importance); -1 for the Unspecified bucket
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("weight")]
    public double? Weight { get; init; }

    /// <summary>
    /// Number of collections with this tag
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("collectionCount")]
    public long? CollectionCount { get; init; }

    /// <summary>
    /// Projection discriminator identifying this response variant
    /// </summary>
    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-chm-cols-histo";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
