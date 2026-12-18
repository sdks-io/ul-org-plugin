using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Batch lookup request for carcinogenic classification by cichem_id
/// </summary>
public record CarcinogenicClassificationBatchByCichemIdRequest
{
    /// <summary>
    /// List of cichem_id values (required, non-empty)
    /// </summary>
    [JsonPropertyName("cichemIds")]
    [MinLength(1)]
    [MaxLength(2000)]
    public required IReadOnlyList<string> CichemIds
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(CarcinogenicClassificationBatchByCichemIdRequest? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return CichemIds.ValueEquals(other.CichemIds)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(CichemIds);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
