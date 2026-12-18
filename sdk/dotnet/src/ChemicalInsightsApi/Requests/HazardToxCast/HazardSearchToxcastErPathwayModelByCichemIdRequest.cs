using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardToxCast;

/// <summary>
/// The inputs of the HazardSearchToxcastErPathwayModelByCichemId operation.
/// </summary>
public sealed record HazardSearchToxcastErPathwayModelByCichemIdRequest
{
    /// <summary>
    /// CIChem chemical identifier
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public ToxcastErPathwayModelProjection? Projection { get; init; }
}
