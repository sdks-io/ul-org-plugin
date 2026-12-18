using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardOpera;

/// <summary>
/// The inputs of the HazardBatchSearchOperaCatmosEndpointByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchOperaCatmosEndpointByCichemIdRequest
{
    /// <summary>
    /// Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public OperaCatmosEndpointProjection? Projection { get; init; }

    /// <summary>
    /// Batch lookup request by cichem_id
    /// </summary>
    public required OperaCatmosEndpointBatchRequest Body { get; init; }
}
