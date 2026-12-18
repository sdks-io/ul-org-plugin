using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardHttr;

/// <summary>
/// The inputs of the HazardSearchHttrSignatureByCichemId operation.
/// </summary>
public sealed record HazardSearchHttrSignatureByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Unique Chemical ID
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection: detail (default) or cipher-httr-signature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public HttrSignatureProjection? Projection { get; init; }
}
