using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardAssayBioactivity;

/// <summary>
/// The inputs of the HazardSearchBioactivitySummaryByCichemId operation.
/// </summary>
public sealed record HazardSearchBioactivitySummaryByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection. Allowed values: detail (default, all columns), cipher-ta-exec-sum (compact executive summary), cipher-assay-summary (chemistry-enriched summary). The uppercase enum names CIPHER_PROJECTION and CIPHER are also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public BioactivitySummaryProjection? Projection { get; init; }
}
