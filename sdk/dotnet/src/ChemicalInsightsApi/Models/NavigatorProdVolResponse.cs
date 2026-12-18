using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Cipher production volume response with formatted display fields
/// </summary>
public record NavigatorProdVolResponse
{
    /// <summary>
    /// Chemical identifier
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Reported chemical identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedChemicalId")]
    public string? ReportedChemicalId { get; init; }

    /// <summary>
    /// Country/region type with formatted line breaks
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("countryRegionType")]
    public string? CountryRegionType { get; init; }

    /// <summary>
    /// Year as integer
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("year")]
    public int? Year { get; init; }

    /// <summary>
    /// Central amount normalized to kilograms
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("kgCentral")]
    public double? KgCentral { get; init; }

    /// <summary>
    /// Minimum amount normalized to kilograms
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("kgMin")]
    public double? KgMin { get; init; }

    /// <summary>
    /// Maximum amount normalized to kilograms
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("kgMax")]
    public double? KgMax { get; init; }

    /// <summary>
    /// Formatted hover text with region, year, and volume details
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("hoverText")]
    public string? HoverText { get; init; }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-prod-vol";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
