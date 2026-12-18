using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardOpera;

/// <summary>
/// The inputs of the HazardSearchOperaCerappComparaEndpointByCichemId operation.
/// </summary>
public sealed record HazardSearchOperaCerappComparaEndpointByCichemIdRequest
{
    /// <summary>
    /// Chemical identifier (cichem_id)
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public OperaCerappComparaEndpointProjection? Projection { get; init; }
}
