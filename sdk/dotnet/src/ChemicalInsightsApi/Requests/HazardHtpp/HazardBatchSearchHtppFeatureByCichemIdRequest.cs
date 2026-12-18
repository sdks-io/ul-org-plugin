using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardHtpp;

/// <summary>
/// The inputs of the HazardBatchSearchHtppFeatureByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchHtppFeatureByCichemIdRequest
{
    /// <summary>
    /// Response projection. Allowed values: detail (default) or cipher-htpp-feature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public HtppFeatureProjection? Projection { get; init; }

    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required HtppFeatureBatchRequest Body { get; init; }
}
