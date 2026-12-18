using System;
using System.Text.Json;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Extensions;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Detail projection of chemical properties using the current v1 schema
/// </summary>
public record ChemicalPropertyDetailResponse
{
    /// <summary>
    /// Internal record identifier
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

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
    /// Data export date (ISO-8601 timestamp)
    /// </summary>
    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    /// <summary>
    /// Data version
    /// </summary>
    [JsonPropertyName("dataVersion")]
    public required string DataVersion
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Standardized property value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("valueStd")]
    public double? ValueStd { get; init; }

    /// <summary>
    /// Standard units for value_std
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("unitsStd")]
    public string? UnitsStd { get; init; }

    /// <summary>
    /// Numeric property value before unit standardization
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("originalValue")]
    public double? OriginalValue { get; init; }

    /// <summary>
    /// Units reported by the source
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("originalUnits")]
    public string? OriginalUnits { get; init; }

    /// <summary>
    /// Record-level metadata as JSON; structure varies by source
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("details")]
    public JsonElement? Details { get; init; }

    /// <summary>
    /// Source name for the record
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sourceName")]
    public string? SourceName { get; init; }

    /// <summary>
    /// Full citation or reference text for the source
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sourceText")]
    public string? SourceText { get; init; }

    /// <summary>
    /// URL associated with the source
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("url")]
    public string? Url { get; init; }

    /// <summary>
    /// Whether the record is empirical/measured
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("empirical")]
    public bool? Empirical { get; init; }

    /// <summary>
    /// Name of the property
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("propertyName")]
    public string? PropertyName { get; init; }

    /// <summary>
    /// Description of the property
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("description")]
    public string? Description { get; init; }

    /// <summary>
    /// QC level for the record
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("qcLevel")]
    public string? QcLevel { get; init; }

    /// <summary>
    /// QC level description
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("qcDescription")]
    public string? QcDescription { get; init; }

    /// <summary>
    /// Projection discriminator identifying this response variant
    /// </summary>
    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "detail";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];

    public virtual bool Equals(ChemicalPropertyDetailResponse? other)
    {
        if (ReferenceEquals(this, other))
            return true;

        if (other is null || EqualityContract != other.EqualityContract)
            return false;

        return Id.ValueEquals(other.Id)
            && CichemId.ValueEquals(other.CichemId)
            && ExportDate.ValueEquals(other.ExportDate)
            && DataVersion.ValueEquals(other.DataVersion)
            && ValueStd.ValueEquals(other.ValueStd)
            && UnitsStd.ValueEquals(other.UnitsStd)
            && OriginalValue.ValueEquals(other.OriginalValue)
            && OriginalUnits.ValueEquals(other.OriginalUnits)
            && Details.ValueEquals(other.Details)
            && SourceName.ValueEquals(other.SourceName)
            && SourceText.ValueEquals(other.SourceText)
            && Url.ValueEquals(other.Url)
            && Empirical.ValueEquals(other.Empirical)
            && PropertyName.ValueEquals(other.PropertyName)
            && Description.ValueEquals(other.Description)
            && QcLevel.ValueEquals(other.QcLevel)
            && QcDescription.ValueEquals(other.QcDescription)
            && Projection.ValueEquals(other.Projection)
            && AdditionalProperties.ValueEquals(other.AdditionalProperties);
    }

    public override int GetHashCode()
    {
        var hash = new HashCode();
        hash.Add(EqualityContract);
        hash.AddValue(Id);
        hash.AddValue(CichemId);
        hash.AddValue(ExportDate);
        hash.AddValue(DataVersion);
        hash.AddValue(ValueStd);
        hash.AddValue(UnitsStd);
        hash.AddValue(OriginalValue);
        hash.AddValue(OriginalUnits);
        hash.AddValue(Details);
        hash.AddValue(SourceName);
        hash.AddValue(SourceText);
        hash.AddValue(Url);
        hash.AddValue(Empirical);
        hash.AddValue(PropertyName);
        hash.AddValue(Description);
        hash.AddValue(QcLevel);
        hash.AddValue(QcDescription);
        hash.AddValue(Projection);
        hash.AddValue(AdditionalProperties);

        return hash.ToHashCode();
    }
}
