using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Search response wrapper for bioactivity-summary
/// </summary>
public record BioactivitySummaryEntrySearchResponse
{
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("data")]
    public IReadOnlyList<BioactivitySummaryEntryResponse>? Data { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("total")]
    public long? Total { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("suggestions")]
    public IReadOnlyList<string>? Suggestions { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "detail";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(BioactivitySummaryEntrySearchResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Data.ValueEquals(other.Data)
            && Total.ValueEquals(other.Total)
            && Suggestions.ValueEquals(other.Suggestions)
            && Projection.ValueEquals(other.Projection)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(Data);
        hash.AddValue(Total);
        hash.AddValue(Suggestions);
        hash.AddValue(Projection);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
