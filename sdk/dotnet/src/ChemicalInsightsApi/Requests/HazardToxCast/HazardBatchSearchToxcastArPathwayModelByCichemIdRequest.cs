using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardToxCast;

/// <summary>
/// The inputs of the HazardBatchSearchToxcastArPathwayModelByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchToxcastArPathwayModelByCichemIdRequest
{
    /// <summary>
    /// Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public ToxcastArPathwayModelProjection? Projection { get; init; }

    /// <summary>
    /// Batch request containing CIChem IDs
    /// </summary>
    public required ToxcastArPathwayModelBatchRequest Body { get; init; }
}
