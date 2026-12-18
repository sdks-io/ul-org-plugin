using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Toxicokinetic parameters predicted using HTTK models (including metadata).
/// </summary>
public record HttkFullResponse
{
    /// <summary>
    /// Surrogate row identifier for the materialized view.
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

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
    /// Description of the toxicokinetic parameter (e.g. half-life, total clearance).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("httkParameter")]
    public string? HttkParameter { get; init; }

    /// <summary>
    /// Value of the parameter.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("httkValue")]
    public string? HttkValue { get; init; }

    /// <summary>
    /// Units of the parameter value.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("units")]
    public string? Units { get; init; }

    /// <summary>
    /// Species for which the prediction was made.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("httkSpecies")]
    public string? HttkSpecies { get; init; }

    /// <summary>
    /// Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("datasourcespecies")]
    public string? Datasourcespecies { get; init; }

    /// <summary>
    /// Digital Object Identifier (DOI) of the reference for the HTTK data, if available.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("httkRefDoi")]
    public string? HttkRefDoi { get; init; }

    /// <summary>
    /// PubMed ID (PMID) of the reference for the HTTK data, if available.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("httkRefPid")]
    public string? HttkRefPid { get; init; }

    /// <summary>
    /// Citation text for the reference for the HTTK data.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("httkReference")]
    public string? HttkReference { get; init; }

    /// <summary>
    /// Name of the toxicokinetic model (e.g. sumclearancespfas, 3compartmentss).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("model")]
    public string? Model { get; init; }

    /// <summary>
    /// Digital Object Identifier (DOI) of the reference describing the model, if available.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("modelRefDoi")]
    public string? ModelRefDoi { get; init; }

    /// <summary>
    /// PubMed ID (PMID) of the reference describing the model, if available.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("modelRefPmid")]
    public string? ModelRefPmid { get; init; }

    /// <summary>
    /// Citation text for the reference describing the model.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("modelRef")]
    public string? ModelRef { get; init; }

    /// <summary>
    /// Percentile of the population represented by this cohort/simulation.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("percentile")]
    public string? Percentile { get; init; }

    /// <summary>
    /// Species represented by the cohort (e.g. human, rat).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cohortSpecies")]
    public string? CohortSpecies { get; init; }

    /// <summary>
    /// Source of the population data used to build the cohort.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cohortSource")]
    public string? CohortSource { get; init; }

    /// <summary>
    /// Free-text description of the cohort.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("description")]
    public string? Description { get; init; }

    /// <summary>
    /// Whether the Monte Carlo simulation includes measurement uncertainty.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("uncertainty")]
    public bool? Uncertainty { get; init; }

    /// <summary>
    /// Whether the Monte Carlo simulation includes biological variability.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("variability")]
    public bool? Variability { get; init; }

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
