using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// POD navigator wrapper response with HTPP and HTTR POD data
/// </summary>
public record ProfilingPodNavigatorWrapperResponse
{
    /// <summary>
    /// List of HTTR POD records
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("httrPODs")]
    public IReadOnlyList<HttrPodNavigatorResponse>? HttrPoDs { get; init; }

    /// <summary>
    /// List of HTPP POD records
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("htppPODs")]
    public IReadOnlyList<HtppPodNavigatorResponse>? HtppPoDs { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-pod";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(ProfilingPodNavigatorWrapperResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return HttrPoDs.ValueEquals(other.HttrPoDs)
            && HtppPoDs.ValueEquals(other.HtppPoDs)
            && Projection.ValueEquals(other.Projection)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(HttrPoDs);
        hash.AddValue(HtppPoDs);
        hash.AddValue(Projection);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
