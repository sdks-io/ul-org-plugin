using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// IVIVE factors predicted with HTTK (including metadata).
/// </summary>
public record IviveFullResponse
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
    /// Citation text for the reference for the IVIVE data.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reference")]
    public string? Reference { get; init; }

    /// <summary>
    /// PubMed ID (PMID) of the reference for the IVIVE data, if available.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pmid")]
    public string? Pmid { get; init; }

    /// <summary>
    /// Digital Object Identifier (DOI) of the reference for the IVIVE data, if available.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("doi")]
    public string? Doi { get; init; }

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
    [JsonPropertyName("cohortPercentile")]
    public string? CohortPercentile { get; init; }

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
    [JsonPropertyName("cohortDescription")]
    public string? CohortDescription { get; init; }

    /// <summary>
    /// Description of the route of exposure (e.g. oral, dermal, inhalation).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("routeDescription")]
    public string? RouteDescription { get; init; }

    /// <summary>
    /// Units of the unit exposure magnitude (e.g. mg/kg/day, ppm).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("routeUnits")]
    public string? RouteUnits { get; init; }

    /// <summary>
    /// Magnitude of the unit exposure used for the Css calculation.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("routeMagnitude")]
    public double? RouteMagnitude { get; init; }

    /// <summary>
    /// Description of the predicted parameter (e.g. Css).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("iviveParameter")]
    public string? IviveParameter { get; init; }

    /// <summary>
    /// Whether the value is a measurement or a prediction.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("iviveType")]
    public string? IviveType { get; init; }

    /// <summary>
    /// Value of the parameter.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("iviveValue")]
    public double? IviveValue { get; init; }

    /// <summary>
    /// Whether an in vivo measured oral bioavailability (Foral) was used for this calculation.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("invivoforal")]
    public bool? Invivoforal { get; init; }

    /// <summary>
    /// Whether the underlying HTTK parameters were measured, QSPR-predicted, or a mix.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("httkbasis")]
    public string? Httkbasis { get; init; }

    /// <summary>
    /// Units of the parameter value.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("iviveUnits")]
    public string? IviveUnits { get; init; }

    /// <summary>
    /// Species for which the prediction was made.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("iviveSpecies")]
    public string? IviveSpecies { get; init; }

    /// <summary>
    /// Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("datasourcespecies")]
    public string? Datasourcespecies { get; init; }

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

    /// <summary>
    /// Whether the Monte Carlo simulation includes measurement uncertainty.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cohortUncertainty")]
    public bool? CohortUncertainty { get; init; }

    /// <summary>
    /// Whether the Monte Carlo simulation includes biological variability.
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cohortVariability")]
    public bool? CohortVariability { get; init; }

    /// <summary>
    /// Route of exposure (e.g. oral, dermal, inhalation).
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("route")]
    public string? Route { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
