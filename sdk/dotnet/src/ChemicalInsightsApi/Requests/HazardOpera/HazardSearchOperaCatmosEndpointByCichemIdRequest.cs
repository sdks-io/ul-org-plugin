using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardOpera;

/// <summary>
/// The inputs of the HazardSearchOperaCatmosEndpointByCichemId operation.
/// </summary>
public sealed record HazardSearchOperaCatmosEndpointByCichemIdRequest
{
    /// <summary>
    /// Chemical identifier (cichem_id)
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public OperaCatmosEndpointProjection? Projection { get; init; }
}
