using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Per-endpoint (aeid) assay-design annotations: assay/source/target/gene metadata.
/// </summary>
public record AssayAnnotationSummaryResponse
{
    /// <summary>
    /// Surrogate bigint row key for this materialized view (ROW_NUMBER)
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

    /// <summary>
    /// invitrodb assay endpoint id (aeid)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aeid")]
    public int? Aeid { get; init; }

    /// <summary>
    /// Name of the assay component endpoint (aeid)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayComponentEndpointName")]
    public string? AssayComponentEndpointName { get; init; }

    /// <summary>
    /// Intended target family of the assay (e.g. nuclear receptor)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("intendedTargetFamily")]
    public string? IntendedTargetFamily { get; init; }

    /// <summary>
    /// Human-readable assay name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayName")]
    public string? AssayName { get; init; }

    /// <summary>
    /// Assay description text
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayDesc")]
    public string? AssayDesc { get; init; }

    /// <summary>
    /// Assay readout timepoint in hours
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("timepointHr")]
    public double? TimepointHr { get; init; }

    /// <summary>
    /// NCBI taxonomy id of the assay organism
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ncbiTaxonId")]
    public int? NcbiTaxonId { get; init; }

    /// <summary>
    /// Source organism of the assay biological system
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("organism")]
    public string? Organism { get; init; }

    /// <summary>
    /// Tissue of origin for the assay system
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("tissue")]
    public string? Tissue { get; init; }

    /// <summary>
    /// Cell format of the assay (e.g. cell line, primary cells, cell-free)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cellFormat")]
    public string? CellFormat { get; init; }

    /// <summary>
    /// Short name of the cell line or cell type used
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cellShortName")]
    public string? CellShortName { get; init; }

    /// <summary>
    /// Assay source or vendor name (e.g. ATG, NVS, BSK)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assaySourceName")]
    public string? AssaySourceName { get; init; }

    /// <summary>
    /// Assay collections (lists) containing this endpoint (semicolon list)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayListNames")]
    public string? AssayListNames { get; init; }

    /// <summary>
    /// Official gene symbols for the assay targets (semicolon list)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("officialSymbolCollapsed")]
    public string? OfficialSymbolCollapsed { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}
