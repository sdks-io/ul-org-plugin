using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Composition of consumer products in CiExpo-Use
/// </summary>
public record ProductCompositionResponse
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
    /// Product name as reported in source document
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("productName")]
    public string? ProductName { get; init; }

    /// <summary>
    /// Cleaned minimum weight fraction of chemical in product, where available
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cleanMinWf")]
    public double? CleanMinWf { get; init; }

    /// <summary>
    /// Cleaned central weight fraction of chemical in product, where available
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cleanCentralWf")]
    public double? CleanCentralWf { get; init; }

    /// <summary>
    /// Cleaned maximum weight fraction of chemical in product, where available
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cleanMaxWf")]
    public double? CleanMaxWf { get; init; }

    /// <summary>
    /// Product use category kind (e.g., formulation, article, occupation)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pucKind")]
    public string? PucKind { get; init; }

    /// <summary>
    /// Product use category general category
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("generalCategory")]
    public string? GeneralCategory { get; init; }

    /// <summary>
    /// Product Use category product family
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("productFamily")]
    public string? ProductFamily { get; init; }

    /// <summary>
    /// Product use category product type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("productType")]
    public string? ProductType { get; init; }

    /// <summary>
    /// Universal Product Code associated with product, where available
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("upc")]
    public string? Upc { get; init; }

    /// <summary>
    /// Product component
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("component")]
    public string? Component { get; init; }

    /// <summary>
    /// Chemical function category, either OECD harmonized category or custom harmonized category
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("functionCategory")]
    public string? FunctionCategory { get; init; }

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
    /// Product use category classification method
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pucClassificationMethod")]
    public string? PucClassificationMethod { get; init; }

    /// <summary>
    /// Short name for product use category
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pucShort")]
    public string? PucShort { get; init; }

    /// <summary>
    /// Combined name for product use category
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pucCombined")]
    public string? PucCombined { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
