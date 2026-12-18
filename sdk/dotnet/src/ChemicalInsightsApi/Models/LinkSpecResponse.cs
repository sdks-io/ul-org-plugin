using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// A single active UI link specification.
/// </summary>
public record LinkSpecResponse
{
    /// <summary>
    /// Unique key used by the frontend to resolve link behavior.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("linkKey")]
    public string? LinkKey { get; init; }

    /// <summary>
    /// Type of link: FIXED_URL or ATTRIBUTE_TEMPLATE.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("linkType")]
    public string? LinkType { get; init; }

    /// <summary>
    /// Static URL used when linkType is FIXED_URL.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("fixedUrl")]
    public string? FixedUrl { get; init; }

    /// <summary>
    /// URL template with a placeholder used when linkType is ATTRIBUTE_TEMPLATE.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("urlTemplate")]
    public string? UrlTemplate { get; init; }

    /// <summary>
    /// Name of the attribute from the current UI data object substituted into the urlTemplate.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("replacementAttributeName")]
    public string? ReplacementAttributeName { get; init; }

    /// <summary>
    /// Human-readable description of what this link does.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("description")]
    public string? Description { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
