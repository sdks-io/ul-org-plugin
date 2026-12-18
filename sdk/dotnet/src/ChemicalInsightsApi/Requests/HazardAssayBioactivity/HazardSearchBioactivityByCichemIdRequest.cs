using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardAssayBioactivity;

/// <summary>
/// The inputs of the HazardSearchBioactivityByCichemId operation.
/// </summary>
public sealed record HazardSearchBioactivityByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Projection to return: detail (default), cipher-potency-details. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public BioactivityProjection? Projection { get; init; }
}
