using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardAssayMc;

/// <summary>
/// The inputs of the HazardSearchMcRepresentativeSampleByCichemId operation.
/// </summary>
public sealed record HazardSearchMcRepresentativeSampleByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection. Allowed values: detail (default, all columns), cipher-mbc-dist-histo (active-hit AC50 potency, compact). The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public McRepresentativeSampleProjection? Projection { get; init; }
}
