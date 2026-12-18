using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// Minimum bioactive concentrations (MBC) and MBC-derived AEDs per substance.
/// </summary>
public record MinimumBioactivityResponse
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
    /// Minimum bioactive concentration across the targeted assay battery (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mbcTargetedBattery")]
    public double? MbcTargetedBattery { get; init; }

    /// <summary>
    /// 5th-percentile ACC minimum bioactive concentration (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mbcAccP05")]
    public double? MbcAccP05 { get; init; }

    /// <summary>
    /// 5th-percentile AC50 minimum bioactive concentration (uM)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mbcAc50P05")]
    public double? MbcAc50P05 { get; init; }

    /// <summary>
    /// AED of the targeted-battery MBC, sum-of-clearances 50th-pct Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mbcTargetedBatteryAedSumcl50")]
    public double? MbcTargetedBatteryAedSumcl50 { get; init; }

    /// <summary>
    /// AED of the 5th-pct ACC MBC, sum-of-clearances 50th-pct Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mbcAccP05AedSumcl50")]
    public double? MbcAccP05AedSumcl50 { get; init; }

    /// <summary>
    /// AED of the 5th-pct AC50 MBC, sum-of-clearances 50th-pct Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mbcAc50P05AedSumcl50")]
    public double? MbcAc50P05AedSumcl50 { get; init; }

    /// <summary>
    /// AED of the targeted-battery MBC, sum-of-clearances 95th-pct Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mbcTargetedBatteryAedSumcl95")]
    public double? MbcTargetedBatteryAedSumcl95 { get; init; }

    /// <summary>
    /// AED of the 5th-pct ACC MBC, sum-of-clearances 95th-pct Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mbcAccP05AedSumcl95")]
    public double? MbcAccP05AedSumcl95 { get; init; }

    /// <summary>
    /// AED of the 5th-pct AC50 MBC, sum-of-clearances 95th-pct Css (mg/kg/day)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("mbcAc50P05AedSumcl95")]
    public double? MbcAc50P05AedSumcl95 { get; init; }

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
