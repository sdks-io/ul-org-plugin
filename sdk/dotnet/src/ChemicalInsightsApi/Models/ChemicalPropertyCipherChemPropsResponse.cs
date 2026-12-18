using System;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Aggregated chemical property values by property name for a cichem_id
/// </summary>
public record ChemicalPropertyCipherChemPropsResponse
{
    /// <summary>
    /// Chemical identifier (cichem_id)
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Property name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("propertyName")]
    public string? PropertyName { get; init; }

    /// <summary>
    /// Median property value for the property set
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("propertyValue")]
    public double? PropertyValue { get; init; }

    /// <summary>
    /// Units for the aggregated property value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("unitsStd")]
    public string? UnitsStd { get; init; }

    /// <summary>
    /// Total number of matching records in the grouped set
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("numRecords")]
    public long? NumRecords { get; init; }

    /// <summary>
    /// Property description
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("description")]
    public string? Description { get; init; }

    /// <summary>
    /// Whether the source values are empirical or predicted
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("propertyType")]
    public string? PropertyType { get; init; }

    /// <summary>
    /// Original source records aggregated into one property bucket as a JSON array
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("originalRecords")]
    public JsonElement? OriginalRecords { get; init; }

    /// <summary>
    /// Projection discriminator identifying this response variant
    /// </summary>
    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-chem-props";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(ChemicalPropertyCipherChemPropsResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return CichemId.ValueEquals(other.CichemId)
            && PropertyName.ValueEquals(other.PropertyName)
            && PropertyValue.ValueEquals(other.PropertyValue)
            && UnitsStd.ValueEquals(other.UnitsStd)
            && NumRecords.ValueEquals(other.NumRecords)
            && Description.ValueEquals(other.Description)
            && PropertyType.ValueEquals(other.PropertyType)
            && OriginalRecords.ValueEquals(other.OriginalRecords)
            && Projection.ValueEquals(other.Projection)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(CichemId);
        hash.AddValue(PropertyName);
        hash.AddValue(PropertyValue);
        hash.AddValue(UnitsStd);
        hash.AddValue(NumRecords);
        hash.AddValue(Description);
        hash.AddValue(PropertyType);
        hash.AddValue(OriginalRecords);
        hash.AddValue(Projection);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
