using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Detail projection of ToxCast AR pathway model (all fields including confidence intervals, cytotoxicity, and pseudo AC metrics)
/// </summary>
public record ToxcastArPathwayModelDetailResponse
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
    /// Mode of agonist activity
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("agonistMode")]
    public string? AgonistMode { get; init; }

    /// <summary>
    /// Area under the curve for agonist activity
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aucAgonist")]
    public double? AucAgonist { get; init; }

    /// <summary>
    /// Minimum 95% confidence interval for agonist AUC
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aucAgonistMin95ci")]
    public double? AucAgonistMin95Ci { get; init; }

    /// <summary>
    /// Maximum 95% confidence interval for agonist AUC
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aucAgonistMax95ci")]
    public double? AucAgonistMax95Ci { get; init; }

    /// <summary>
    /// Mode of antagonist activity
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("antagonistMode")]
    public string? AntagonistMode { get; init; }

    /// <summary>
    /// Area under the curve for antagonist activity
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aucAntagonist")]
    public double? AucAntagonist { get; init; }

    /// <summary>
    /// Minimum 95% confidence interval for antagonist AUC
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aucAntagonistMin95ci")]
    public double? AucAntagonistMin95Ci { get; init; }

    /// <summary>
    /// Maximum 95% confidence interval for antagonist AUC
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("aucAntagonistMax95ci")]
    public double? AucAntagonistMax95Ci { get; init; }

    /// <summary>
    /// Antagonist confirmation data flag
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("antConfirmationDataFlag")]
    public string? AntConfirmationDataFlag { get; init; }

    /// <summary>
    /// Confidence score
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("confScore")]
    public int? ConfScore { get; init; }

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
    /// Average Z-score
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("avgZcore")]
    public double? AvgZcore { get; init; }

    /// <summary>
    /// Median cytotoxicity in micromolar
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxMedianUm")]
    public double? CytotoxMedianUm { get; init; }

    /// <summary>
    /// Lower bound cytotoxicity in micromolar
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxLowerBoundUm")]
    public double? CytotoxLowerBoundUm { get; init; }

    /// <summary>
    /// Number of cytotoxicity assays hit
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("cytotoxAssaysHit")]
    public int? CytotoxAssaysHit { get; init; }

    /// <summary>
    /// Median pseudo AC50 value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pseudoAc50Median")]
    public double? PseudoAc50Median { get; init; }

    /// <summary>
    /// Minimum pseudo AC50 value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pseudoAc50Min")]
    public double? PseudoAc50Min { get; init; }

    /// <summary>
    /// Median pseudo AC10 value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pseudoAc10Median")]
    public double? PseudoAc10Median { get; init; }

    /// <summary>
    /// Minimum pseudo AC10 value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pseudoAc10Min")]
    public double? PseudoAc10Min { get; init; }

    /// <summary>
    /// Median pseudo ACC value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pseudoAccMedian")]
    public double? PseudoAccMedian { get; init; }

    /// <summary>
    /// Minimum pseudo ACC value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pseudoAccMin")]
    public double? PseudoAccMin { get; init; }

    /// <summary>
    /// Median pseudo ACB value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pseudoAcbMedian")]
    public double? PseudoAcbMedian { get; init; }

    /// <summary>
    /// Minimum pseudo ACB value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("pseudoAcbMin")]
    public double? PseudoAcbMin { get; init; }

    /// <summary>
    /// Maximum receptor type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("maximumReceptor")]
    public string? MaximumReceptor { get; init; }

    /// <summary>
    /// Number of assays tested
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssaysTested")]
    public int? NAssaysTested { get; init; }

    /// <summary>
    /// Number of assays hit
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssaysHit")]
    public int? NAssaysHit { get; init; }

    /// <summary>
    /// Number of assays hit with high Z-score
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssaysHitHiZ")]
    public int? NAssaysHitHiZ { get; init; }

    /// <summary>
    /// Number of assays hit with low Z-score
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("nAssaysHitLoZ")]
    public int? NAssaysHitLoZ { get; init; }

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
