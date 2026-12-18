using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Summary of commercial or consumer use categories in EPA CDR
/// </summary>
public record CdrConsumerSummaryResponse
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
    /// Consumer or commercial product category in which chemical is used, as reported in EPA CDR
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("consumerCommercialProductCategory")]
    public string? ConsumerCommercialProductCategory { get; init; }

    /// <summary>
    /// Number of CDR facilities reporting category
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("numFacilities")]
    public int? NumFacilities { get; init; }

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
