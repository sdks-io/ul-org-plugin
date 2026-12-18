using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardHttr;

/// <summary>
/// The inputs of the HazardBatchSearchHttrPodByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchHttrPodByCichemIdRequest
{
    /// <summary>
    /// Response projection. Allowed values: detail (default) or cipher-httr-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public HttrPodProjection? Projection { get; init; }

    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required HttrPodBatchRequest Body { get; init; }
}
