using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// EPA CDR Consumer and Commercial use data
/// </summary>
public record CdrConsumerDataResponse
{
    /// <summary>
    /// Table primary key
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// Chemical Insights Registry of Chemicals Identifier
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// EPA DSSTox Substance Identifier
    /// </summary>
    [JsonPropertyName("dtxsid")]
    public required string Dtxsid
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Chemical name as reported in source
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedChemicalName")]
    public string? ReportedChemicalName { get; init; }

    /// <summary>
    /// Chemical identifier as reported in source
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportedChemicalId")]
    public string? ReportedChemicalId { get; init; }

    /// <summary>
    /// Consumer or commercial product category in which chemical is used, as reported in EPA CDR
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("consumerCommercialProductCategory")]
    public string? ConsumerCommercialProductCategory { get; init; }

    /// <summary>
    /// Text description of other category from CDR
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("otherCategoryDescription")]
    public string? OtherCategoryDescription { get; init; }

    /// <summary>
    /// EPA Facility Registry Service Identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("epaFacilityRegistryId")]
    public string? EpaFacilityRegistryId { get; init; }

    /// <summary>
    /// Facility address part 1
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("siteAddressLine1")]
    public string? SiteAddressLine1 { get; init; }

    /// <summary>
    /// Facility address part 2
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("siteAddressLine2")]
    public string? SiteAddressLine2 { get; init; }

    /// <summary>
    /// Facility city
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("siteCity")]
    public string? SiteCity { get; init; }

    /// <summary>
    /// Facility county or parish
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("siteCountyParish")]
    public string? SiteCountyParish { get; init; }

    /// <summary>
    /// Facility state
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("siteState")]
    public string? SiteState { get; init; }

    /// <summary>
    /// Facility postal code
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sitePostalCode")]
    public string? SitePostalCode { get; init; }

    /// <summary>
    /// Date exported from database
    /// </summary>
    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    /// <summary>
    /// Database version
    /// </summary>
    [JsonPropertyName("dataVersion")]
    public required string DataVersion
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Short category name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("shortCategory")]
    public string? ShortCategory { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
