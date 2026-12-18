using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// In vitro measurements of toxicokinetic properties (including metadata).
/// </summary>
public record InVitroTkFullResponse
{
    /// <summary>
    /// Internal chemical identifier used by Chemical Insights.
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Citation text for the reference for the in vitro data.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reference")]
    public string? Reference { get; init; }

    /// <summary>
    /// PubMed ID (PMID) of the reference for the in vitro data, if available.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pmid")]
    public string? Pmid { get; init; }

    /// <summary>
    /// Digital Object Identifier (DOI) of the reference for the in vitro data, if available.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("doi")]
    public string? Doi { get; init; }

    /// <summary>
    /// Description of the parameter (e.g. Clint, fup, Caco-2 permeability).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("invitrotkParameter")]
    public string? InvitrotkParameter { get; init; }

    /// <summary>
    /// Whether the value is a measurement or a prediction.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("invitrotkType")]
    public string? InvitrotkType { get; init; }

    /// <summary>
    /// Value of the parameter.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("invitrotkValue")]
    public double? InvitrotkValue { get; init; }

    /// <summary>
    /// Units of the parameter value.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("units")]
    public string? Units { get; init; }

    /// <summary>
    /// Species for which the measurement was made.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("species")]
    public string? Species { get; init; }

    /// <summary>
    /// Date this materialized view was refreshed/exported.
    /// </summary>
    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    /// <summary>
    /// Semantic version of the data contract for this materialized view.
    /// </summary>
    [JsonPropertyName("dataVersion")]
    public required string DataVersion
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
