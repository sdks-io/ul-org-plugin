using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardHttr;

/// <summary>
/// The inputs of the HazardBatchSearchHttrSignatureByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchHttrSignatureByCichemIdRequest
{
    /// <summary>
    /// Response projection. Allowed values: detail (default) or cipher-httr-signature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public HttrSignatureProjection? Projection { get; init; }

    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required HttrSignatureBatchRequest Body { get; init; }
}
