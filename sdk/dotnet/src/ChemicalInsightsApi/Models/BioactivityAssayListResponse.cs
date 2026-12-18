using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// mv_bioactivity exploded by assay-list membership (one row per endpoint x list).
/// </summary>
public record BioactivityAssayListResponse
{
    /// <summary>
    /// Surrogate bigint row key for this materialized view (ROW_NUMBER)
    /// </summary>
    [JsonPropertyName("id")]
    public required long Id { get; init; }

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
    /// Winning tcplfit2 curve-fit model name (e.g. hill, gnls, cnst)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("modl")]
    public string? Modl { get; init; }

    /// <summary>
    /// tcpl fit category code describing the curve-fit outcome and shape
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("fitc")]
    public int? Fitc { get; init; }

    /// <summary>
    /// Derived fit-category rank (0/1/2) from fitc codes, used to order curve quality
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("fitcOrdr")]
    public int? FitcOrdr { get; init; }

    /// <summary>
    /// Activity probability from the mc5 hitcall model (mc5 actp)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("actp")]
    public double? Actp { get; init; }

    /// <summary>
    /// tcplfit2 winning-model type/directionality indicator (mc5 model_type)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("modelType")]
    public int? ModelType { get; init; }

    /// <summary>
    /// Efficacy cutoff in response units used to call activity (mc)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("coff")]
    public double? Coff { get; init; }

    /// <summary>
    /// Continuous hitcall (0-1 probability the mc series is active) from tcpl mc5
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("hitc")]
    public double? Hitc { get; init; }

    /// <summary>
    /// Active call flag: true when continuous hitcall hitc &gt;= 0.9
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("actc")]
    public bool? Actc { get; init; }

    /// <summary>
    /// Baseline median absolute deviation, the noise estimate for the endpoint (mc)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmad")]
    public double? Bmad { get; init; }

    /// <summary>
    /// Maximum median response observed across tested concentrations (mc)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("maxMed")]
    public double? MaxMed { get; init; }

    /// <summary>
    /// Single-conc efficacy cutoff in response units
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("coffSc")]
    public double? CoffSc { get; init; }

    /// <summary>
    /// Single-conc hitcall (active/inactive) for the sc representative point
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("hitcSc")]
    public double? HitcSc { get; init; }

    /// <summary>
    /// Baseline median absolute deviation for the single-conc data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmadSc")]
    public double? BmadSc { get; init; }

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
    /// tcplfit2 scale parameter a; response-scale term whose meaning depends on the winning model
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("a")]
    public double? A { get; init; }

    /// <summary>
    /// Concentration at 10 percent of maximal response (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ac10")]
    public double? Ac10 { get; init; }

    /// <summary>
    /// Concentration at 1 baseline SD (bmad) above baseline (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ac1sd")]
    public double? Ac1Sd { get; init; }

    /// <summary>
    /// Concentration at 20 percent of maximal response (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ac20")]
    public double? Ac20 { get; init; }

    /// <summary>
    /// Concentration at 5 percent of maximal response (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ac5")]
    public double? Ac5 { get; init; }

    /// <summary>
    /// Half-maximal activity concentration, AC50 (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ac50")]
    public double? Ac50 { get; init; }

    /// <summary>
    /// Loss-side half-maximal concentration for the gain-loss model (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ac50Loss")]
    public double? Ac50Loss { get; init; }

    /// <summary>
    /// Activity concentration at cutoff, ACC: where the curve crosses the cutoff (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("acc")]
    public double? Acc { get; init; }

    /// <summary>
    /// tcplfit2 concentration-scale parameter b; meaning depends on the winning model
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("b")]
    public double? B { get; init; }

    /// <summary>
    /// Benchmark dose concentration producing the benchmark response BMR (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmd")]
    public double? Bmd { get; init; }

    /// <summary>
    /// Lower confidence bound on the benchmark dose (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmdl")]
    public double? Bmdl { get; init; }

    /// <summary>
    /// Upper confidence bound on the benchmark dose (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmdu")]
    public double? Bmdu { get; init; }

    /// <summary>
    /// Benchmark response level used to derive the BMD (response units)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("bmr")]
    public double? Bmr { get; init; }

    /// <summary>
    /// Akaike weight of the constant model vs winning model (continuous hitcall component)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("caikwt")]
    public double? Caikwt { get; init; }

    /// <summary>
    /// Fitted error term: scale of the Student-t error distribution (log scale)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("er")]
    public double? Er { get; init; }

    /// <summary>
    /// Gain AC50 parameter: concentration at half-maximal gain response (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("ga")]
    public double? Ga { get; init; }

    /// <summary>
    /// Continuous hitcall (0-1 active probability) from mc5_param; &gt;=0.9 treated as active
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("hitcall")]
    public double? Hitcall { get; init; }

    /// <summary>
    /// Loss AC50 parameter for the gain-loss (gnls) model (concentration, uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("la")]
    public double? La { get; init; }

    /// <summary>
    /// Lowest observed effect concentration (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("loec")]
    public double? Loec { get; init; }

    /// <summary>
    /// Maximum log-likelihood of the winning model fit
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mll")]
    public double? Mll { get; init; }

    /// <summary>
    /// Gain power / slope (Hill coefficient) parameter of the winning model
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("p")]
    public double? P { get; init; }

    /// <summary>
    /// Loss power / slope parameter for the gain-loss (gnls) model
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("q")]
    public double? Q { get; init; }

    /// <summary>
    /// Root mean square error of the winning model fit
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("rmse")]
    public double? Rmse { get; init; }

    /// <summary>
    /// Modeled top: maximal response of the winning curve in response units
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("top")]
    public double? Top { get; init; }

    /// <summary>
    /// Ratio of modeled top to the efficacy cutoff (dimensionless efficacy)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("topOverCutoff")]
    public double? TopOverCutoff { get; init; }

    /// <summary>
    /// Top parameter (tp): theoretical maximal modeled response of the winning curve
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("tp")]
    public double? Tp { get; init; }

    /// <summary>
    /// Efficacy scaled to cutoff, abs(max_med/coff) when active (dimensionless)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("scaledTop")]
    public double? ScaledTop { get; init; }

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
    /// High-confidence active: hitc&gt;=0.9 and few mc6 flags (nflg&lt;4 or null) and fitc&lt;&gt;36
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("highConfActive")]
    public bool? HighConfActive { get; init; }

    /// <summary>
    /// True when this row is the representative mc sample for the aeid/substance
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("representativeSample")]
    public bool? RepresentativeSample { get; init; }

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
    /// AED from AC50 via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aedAc50Sumcl50")]
    public double? AedAc50Sumcl50 { get; init; }

    /// <summary>
    /// AED from AC50 via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aedAc50Sumcl95")]
    public double? AedAc50Sumcl95 { get; init; }

    /// <summary>
    /// AED from ACC via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aedAccSumcl50")]
    public double? AedAccSumcl50 { get; init; }

    /// <summary>
    /// AED from ACC via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aedAccSumcl95")]
    public double? AedAccSumcl95 { get; init; }

    /// <summary>
    /// AED from BMD via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aedBmdSumcl50")]
    public double? AedBmdSumcl50 { get; init; }

    /// <summary>
    /// AED from BMD via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aedBmdSumcl95")]
    public double? AedBmdSumcl95 { get; init; }

    /// <summary>
    /// Units of the AED values (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aedValUnit")]
    public string? AedValUnit { get; init; }

    /// <summary>
    /// HTTK toxicokinetic model used to derive Css and AEDs
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("httkModel")]
    public string? HttkModel { get; init; }

    /// <summary>
    /// invitrodb release version of the source bioactivity data (e.g. 4.3)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("invitrodbVersion")]
    public string? InvitrodbVersion { get; init; }

    /// <summary>
    /// R httk package version used for the AED calculations
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("httkVersion")]
    public string? HttkVersion { get; init; }

    /// <summary>
    /// AED of the cytotox lower-bound burst using 50th-percentile Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxLowerCss50")]
    public double? CytotoxLowerCss50 { get; init; }

    /// <summary>
    /// AED of the cytotox median burst using 50th-percentile Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxMedianCss50")]
    public double? CytotoxMedianCss50 { get; init; }

    /// <summary>
    /// AED of the cytotox lower-bound burst using 95th-percentile Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxLowerCss95")]
    public double? CytotoxLowerCss95 { get; init; }

    /// <summary>
    /// AED of the cytotox median burst using 95th-percentile Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxMedianCss95")]
    public double? CytotoxMedianCss95 { get; init; }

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
    /// Intended target family of the assay (e.g. nuclear receptor)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("intendedTargetFamily")]
    public string? IntendedTargetFamily { get; init; }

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

    /// <summary>
    /// Raw median cytotoxicity concentration before global-MAD adjustment (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxMedianRaw")]
    public double? CytotoxMedianRaw { get; init; }

    /// <summary>
    /// Median absolute deviation of the cytotoxicity concentrations (log10 scale)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxMad")]
    public double? CytotoxMad { get; init; }

    /// <summary>
    /// Global median absolute deviation floor applied to the cytotox estimate
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("globalMad")]
    public double? GlobalMad { get; init; }

    /// <summary>
    /// Log10 of the median cytotoxicity burst concentration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxMedianLog")]
    public double? CytotoxMedianLog { get; init; }

    /// <summary>
    /// Number of cytotoxicity/burst assays tested for the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxNtested")]
    public double? CytotoxNtested { get; init; }

    /// <summary>
    /// Number of cytotoxicity/burst assays called active for the chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxNhit")]
    public double? CytotoxNhit { get; init; }

    /// <summary>
    /// Log10 of the lower-bound cytotoxicity burst concentration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxLowerBoundLog")]
    public double? CytotoxLowerBoundLog { get; init; }

    /// <summary>
    /// invitrodb internal chemical id (chid)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chid")]
    public int? Chid { get; init; }

    /// <summary>
    /// invitrodb sample id (spid) for the tested chemical sample
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("spid")]
    public string? Spid { get; init; }

    /// <summary>
    /// invitrodb level-5 series id (m5id) for the multi-conc hitcall record
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("m5id")]
    public long? M5Id { get; init; }

    /// <summary>
    /// invitrodb level-4 series id (m4id) for the multi-conc concentration-response series
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("m4id")]
    public long? M4Id { get; init; }

    /// <summary>
    /// invitrodb single-conc level-2 (hitcall) series id (s2id)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("s2id")]
    public long? S2Id { get; init; }

    /// <summary>
    /// invitrodb single-conc level-1 (normalized) series id (s1id)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("s1id")]
    public long? S1Id { get; init; }

    /// <summary>
    /// invitrodb assay list (collection) id
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayListId")]
    public int? AssayListId { get; init; }

    /// <summary>
    /// Assay collection (list) name
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayListName")]
    public string? AssayListName { get; init; }

    /// <summary>
    /// Number of assay endpoints defined in the collection
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssayEndpointsInList")]
    public long? NAssayEndpointsInList { get; init; }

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
