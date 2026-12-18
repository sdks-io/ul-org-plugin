using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// A single UI help content record.
/// </summary>
public record HelpContentResponse
{
    /// <summary>
    /// Primary key for the help content record.
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// Unique key used by the frontend to resolve help content.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("lookupKey")]
    public string? LookupKey { get; init; }

    /// <summary>
    /// Display type of the help content: tooltip or panel.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("displayType")]
    public string? DisplayType { get; init; }

    /// <summary>
    /// Title of the help content. Required for panel type; optional for tooltip.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("title")]
    public string? Title { get; init; }

    /// <summary>
    /// Source of the content: static (markdown_text) or attribute (content_attribute).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("contentSource")]
    public string? ContentSource { get; init; }

    /// <summary>
    /// Static Markdown content when contentSource is static.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("markdownText")]
    public string? MarkdownText { get; init; }

    /// <summary>
    /// Attribute name from the current UI data object when contentSource is attribute.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("contentAttribute")]
    public string? ContentAttribute { get; init; }

    /// <summary>
    /// Timestamp of the last update.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("updateDate")]
    public DateTimeOffset? UpdateDate { get; init; }

    /// <summary>
    /// User or process that last updated the record.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("updateBy")]
    public string? UpdateBy { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
