using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Search response wrapper for skin sensitization summary projection
/// </summary>
public record SkinSensitizationSummarySearchResponse
{
    /// <summary>
    /// Skin sensitization summary records
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("data")]
    public IReadOnlyList<SkinSensitizationSummaryResponse>? Data { get; init; }

    /// <summary>
    /// Total number of matching records
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("total")]
    public long? Total { get; init; }

    /// <summary>
    /// Optional suggestions for related search values
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("suggestions")]
    public IReadOnlyList<string>? Suggestions { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(SkinSensitizationSummarySearchResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Data.ValueEquals(other.Data)
            && Total.ValueEquals(other.Total)
            && Suggestions.ValueEquals(other.Suggestions)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(Data);
        hash.AddValue(Total);
        hash.AddValue(Suggestions);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
