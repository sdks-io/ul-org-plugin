using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardToxCast;

/// <summary>
/// The inputs of the HazardBatchSearchToxcastErPathwayModelByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchToxcastErPathwayModelByCichemIdRequest
{
    /// <summary>
    /// Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public ToxcastErPathwayModelProjection? Projection { get; init; }

    /// <summary>
    /// Batch request containing CIChem IDs
    /// </summary>
    public required ToxcastErPathwayModelBatchRequest Body { get; init; }
}
