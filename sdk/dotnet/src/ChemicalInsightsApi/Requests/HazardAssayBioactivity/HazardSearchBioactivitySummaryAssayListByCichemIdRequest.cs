using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardAssayBioactivity;

/// <summary>
/// The inputs of the HazardSearchBioactivitySummaryAssayListByCichemId operation.
/// </summary>
public sealed record HazardSearchBioactivitySummaryAssayListByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection. The uppercase enum names COVERAGE and ACTIVE are also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail.
    /// </summary>
    public BioactivitySummaryAssayListProjection? Projection { get; init; }
}
