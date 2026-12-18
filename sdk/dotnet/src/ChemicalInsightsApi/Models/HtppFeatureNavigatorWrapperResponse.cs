using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// HTPP feature navigator wrapper response with features and category data
/// </summary>
public record HtppFeatureNavigatorWrapperResponse
{
    /// <summary>
    /// List of HTPP feature records
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("features")]
    public IReadOnlyList<HtppFeatureNavigatorResponse>? Features { get; init; }

    /// <summary>
    /// List of category and treatment condition combinations
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("categories")]
    public IReadOnlyList<HtppCategoryNavigatorResponse>? Categories { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-htpp-feature";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(HtppFeatureNavigatorWrapperResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Features.ValueEquals(other.Features)
            && Categories.ValueEquals(other.Categories)
            && Projection.ValueEquals(other.Projection)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(Features);
        hash.AddValue(Categories);
        hash.AddValue(Projection);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
