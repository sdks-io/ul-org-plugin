using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Cipher projection of ToxCast ER pathway model, flattened for UI presentation
/// </summary>
public record ToxcastErPathwayModelNavigatorResponse
{
    /// <summary>
    /// Type of model used
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("modelType")]
    public string? ModelType { get; init; }

    /// <summary>
    /// Model name or identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("model")]
    public string? Model { get; init; }

    /// <summary>
    /// Biological endpoint measured
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("endpoint")]
    public string? Endpoint { get; init; }

    /// <summary>
    /// Mode of action
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mode")]
    public string? Mode { get; init; }

    /// <summary>
    /// Area under the curve for agonist activity
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("auc")]
    public double? Auc { get; init; }

    /// <summary>
    /// Minimum bound of the 95% confidence interval for AUC
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aucMin95ci")]
    public double? AucMin95Ci { get; init; }

    /// <summary>
    /// Maximum bound of the 95% confidence interval for AUC
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aucMax95ci")]
    public double? AucMax95Ci { get; init; }

    /// <summary>
    /// Digital Object Identifier for reference
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("doi")]
    public string? Doi { get; init; }

    /// <summary>
    /// PubMed ID for reference
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pmid")]
    public int? Pmid { get; init; }

    /// <summary>
    /// Reference name or citation
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("refName")]
    public string? RefName { get; init; }

    /// <summary>
    /// Date when data was exported
    /// </summary>
    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    /// <summary>
    /// Version of the data
    /// </summary>
    [JsonPropertyName("dataVersion")]
    public required string DataVersion
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    [JsonInclude]
    [JsonPropertyName("projection")]
    public string Projection { get; private init; } = "cipher-toxcast-er";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
