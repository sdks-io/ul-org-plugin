using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;
using ChemicalInsightsApi.Core.Validation.Attributes;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Keyset page of exposure predictions
/// </summary>
public record IntakePredictionListResponse
{
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("data")]
    public IReadOnlyList<IntakePredictionDetailResponse>? Data { get; init; }

    /// <summary>
    /// Number of records in this page
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("total")]
    public long? Total { get; init; }

    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("suggestions")]
    public IReadOnlyList<string>? Suggestions { get; init; }

    /// <summary>
    /// Effective page limit
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("limit")]
    [Minimum(1)]
    [Maximum(10000)]
    public int? Limit { get; init; }

    /// <summary>
    /// Next cursor, or null on the last page
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nextCursor")]
    public string? NextCursor { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "full";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(IntakePredictionListResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Data.ValueEquals(other.Data)
            && Total.ValueEquals(other.Total)
            && Suggestions.ValueEquals(other.Suggestions)
            && Limit.ValueEquals(other.Limit)
            && NextCursor.ValueEquals(other.NextCursor)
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
        hash.AddValue(Limit);
        hash.AddValue(NextCursor);
        hash.AddValue(Projection);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
