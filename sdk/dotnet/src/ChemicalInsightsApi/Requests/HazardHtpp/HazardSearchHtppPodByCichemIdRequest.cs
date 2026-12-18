using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardHtpp;

/// <summary>
/// The inputs of the HazardSearchHtppPodByCichemId operation.
/// </summary>
public sealed record HazardSearchHtppPodByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Unique Chemical ID
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public HtppPodProjection? Projection { get; init; }
}
