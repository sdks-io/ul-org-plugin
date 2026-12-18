using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardHttr;

/// <summary>
/// The inputs of the HazardSearchHttrPodByCichemId operation.
/// </summary>
public sealed record HazardSearchHttrPodByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Unique Chemical ID
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection: detail (default) or cipher-httr-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public HttrPodProjection? Projection { get; init; }
}
