using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardHtpp;

/// <summary>
/// The inputs of the HazardBatchSearchHtppPodByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchHtppPodByCichemIdRequest
{
    /// <summary>
    /// Response projection. Allowed values: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public HtppPodProjection? Projection { get; init; }

    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required HtppPodBatchRequest Body { get; init; }
}
