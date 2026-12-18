using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Hazard thumbnail data-domain summary collection (cipher-hzd-thmb projection). Chemical collections summarizing the chemical coverage in each data domain (i.e. exposure, toxicokinetics, hazard, risk).
/// </summary>
public record ChemicalCollectionNavigatorHzdThmbResponse
{
    /// <summary>
    /// Database primary key for the data-domain summary collection
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// Collection identifier stored in the collection_id column
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("collectionId")]
    public long? CollectionId { get; init; }

    /// <summary>
    /// Collection weight (higher weight = higher priority)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("weight")]
    public double? Weight { get; init; }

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
    public int? ChemicalCount { get; init; }

    /// <summary>
    /// Short name for collection
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("name")]
    public string? Name { get; init; }

    /// <summary>
    /// Subdomain within the larger data domain; same value as subdomain, retained for backward compatibility
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("subgroup")]
    public string? Subgroup { get; init; }

    /// <summary>
    /// Indicates a subdomain within the larger data domain (e.g. in vivo vs. in vitro hazard information)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("subdomain")]
    public string? Subdomain { get; init; }

    /// <summary>
    /// Number of chemicals in the subdomain
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("subdomainCount")]
    public int? SubdomainCount { get; init; }

    /// <summary>
    /// Number of chemicals in the full data domain
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("totalCount")]
    public int? TotalCount { get; init; }

    /// <summary>
    /// Projection discriminator identifying this response variant
    /// </summary>
    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-hzd-thmb";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
