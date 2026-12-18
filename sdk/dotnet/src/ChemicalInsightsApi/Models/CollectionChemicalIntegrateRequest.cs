using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Collection groups to combine using union within each group and intersection across groups
/// </summary>
public record CollectionChemicalIntegrateRequest
{
    /// <summary>
    /// Up to three collection groups, with at most five collection_id values per group. Empty groups are ignored.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("collections")]
    public IReadOnlyList<IReadOnlyList<long>>? Collections { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(CollectionChemicalIntegrateRequest? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Collections.ValueEquals(other.Collections)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(Collections);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
