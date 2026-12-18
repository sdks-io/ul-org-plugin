using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardOpera;

/// <summary>
/// The inputs of the HazardBatchSearchOperaCerappComparaEndpointByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest
{
    /// <summary>
    /// Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public OperaCerappComparaEndpointProjection? Projection { get; init; }

    /// <summary>
    /// Batch lookup request by cichem_id
    /// </summary>
    public required OperaCerappComparaEndpointBatchRequest Body { get; init; }
}
