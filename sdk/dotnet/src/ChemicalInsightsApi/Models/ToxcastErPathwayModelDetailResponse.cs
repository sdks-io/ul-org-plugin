using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Detail projection of ToxCast ER pathway model (all fields including threshold values and references)
/// </summary>
public record ToxcastErPathwayModelDetailResponse
{
    /// <summary>
    /// Unique identifier for the model record
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// CIChem chemical identifier
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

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
    [JsonPropertyName("aucAgonist")]
    public double? AucAgonist { get; init; }

    /// <summary>
    /// Minimum bar threshold
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("minbar")]
    public double? Minbar { get; init; }

    /// <summary>
    /// Maximum bar threshold
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("maxbar")]
    public double? Maxbar { get; init; }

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
    public string Projection { get; private init; } = "detail";

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
