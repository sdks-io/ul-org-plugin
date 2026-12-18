using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Compact potency-details navigator view of mv_bioactivity for a single CIChem: curve-fit potency, cytotoxicity, and assay annotation columns.
/// </summary>
public record BioactivityNavigatorPotencyDetailsResponse
{
    /// <summary>
    /// CIChem checksum chemical identifier used to join to CIRI chemical records
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// DSSTox substance identifier (DTXSID) for the tested chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("dsstoxSubstanceId")]
    public string? DsstoxSubstanceId { get; init; }

    /// <summary>
    /// invitrodb assay endpoint id (aeid)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aeid")]
    public long? Aeid { get; init; }

    /// <summary>
    /// Name of the assay component endpoint (aeid)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayComponentEndpointName")]
    public string? AssayComponentEndpointName { get; init; }

    /// <summary>
    /// Assay collections (lists) containing this endpoint (semicolon list)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayListNames")]
    public string? AssayListNames { get; init; }

    /// <summary>
    /// invitrodb level-4 series id (m4id) for the multi-conc concentration-response series
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("m4id")]
    public long? M4Id { get; init; }

    /// <summary>
    /// Continuous hitcall (0-1 probability the mc series is active) from tcpl mc5
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("hitc")]
    public double? Hitc { get; init; }

    /// <summary>
    /// Efficacy cutoff in response units used to call activity (mc)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("coff")]
    public double? Coff { get; init; }

    /// <summary>
    /// Maximum median response observed across tested concentrations (mc)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("maxMed")]
    public double? MaxMed { get; init; }

    /// <summary>
    /// Efficacy scaled to cutoff, abs(max_med/coff) when active (dimensionless)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("scaledTop")]
    public double? ScaledTop { get; init; }

    /// <summary>
    /// Half-maximal activity concentration, AC50 (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ac50")]
    public double? Ac50 { get; init; }

    /// <summary>
    /// Activity concentration at cutoff, ACC: where the curve crosses the cutoff (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("acc")]
    public double? Acc { get; init; }

    /// <summary>
    /// Benchmark dose concentration producing the benchmark response BMR (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmd")]
    public double? Bmd { get; init; }

    /// <summary>
    /// Benchmark response level used to derive the BMD (response units)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmr")]
    public double? Bmr { get; init; }

    /// <summary>
    /// invitrodb single-conc level-2 (hitcall) series id (s2id)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("s2id")]
    public long? S2Id { get; init; }

    /// <summary>
    /// Single-conc hitcall (active/inactive) for the sc representative point
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("hitcSc")]
    public double? HitcSc { get; init; }

    /// <summary>
    /// Single-conc efficacy cutoff in response units
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("coffSc")]
    public double? CoffSc { get; init; }

    /// <summary>
    /// Maximum median response in the single-conc data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("maxMedSc")]
    public double? MaxMedSc { get; init; }

    /// <summary>
    /// Single-conc test concentration for the sc representative point (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("concSc")]
    public double? ConcSc { get; init; }

    /// <summary>
    /// invitrodb mc6 flag method ids raised on the fit (comma-separated list)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("flag")]
    public string? Flag { get; init; }

    /// <summary>
    /// Count of mc6 fit flags raised for the mc series
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nflg")]
    public long? Nflg { get; init; }

    /// <summary>
    /// tcpl fit category code describing the curve-fit outcome and shape
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("fitc")]
    public int? Fitc { get; init; }

    /// <summary>
    /// True when this row is the representative mc sample for the aeid/substance
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("representativeSample")]
    public bool? RepresentativeSample { get; init; }

    /// <summary>
    /// High-confidence active: hitc&gt;=0.9 and few mc6 flags (nflg&lt;4 or null) and fitc&lt;&gt;36
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("highConfActive")]
    public bool? HighConfActive { get; init; }

    /// <summary>
    /// Cytotoxicity burst median concentration (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxMedianUm")]
    public double? CytotoxMedianUm { get; init; }

    /// <summary>
    /// Lower bound of the cytotoxicity burst concentration (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxLowerBoundUm")]
    public double? CytotoxLowerBoundUm { get; init; }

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
    /// Intended target family of the assay (e.g. nuclear receptor)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("intendedTargetFamily")]
    public string? IntendedTargetFamily { get; init; }

    /// <summary>
    /// Official gene symbols for the assay targets (semicolon list)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("officialSymbolCollapsed")]
    public string? OfficialSymbolCollapsed { get; init; }

    /// <summary>
    /// Date the source data were exported from invitrodb/HTTK
    /// </summary>
    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    /// <summary>
    /// Version tag of the served data snapshot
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
