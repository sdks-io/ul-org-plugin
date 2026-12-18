using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Status summary for an exposure cache
/// </summary>
public record CacheStatusResponse
{
    /// <summary>
    /// Cache bean name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cacheName")]
    public string? CacheName { get; init; }

    /// <summary>
    /// Current cache status
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("status")]
    public Status? Status { get; init; }

    /// <summary>
    /// Timestamp of the last successful refresh
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("lastRefreshed")]
    public DateTimeOffset? LastRefreshed { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
