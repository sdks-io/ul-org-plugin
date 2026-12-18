using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardAssayBioactivity;

/// <summary>
/// The inputs of the HazardSearchBioactivityAssayListByCichemId operation.
/// </summary>
public sealed record HazardSearchBioactivityAssayListByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection. The uppercase enum names POTENCY_ASSAY_LIST and POTENCY_TISSUE are also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail.
    /// </summary>
    public BioactivityAssayListProjection? Projection { get; init; }
}
