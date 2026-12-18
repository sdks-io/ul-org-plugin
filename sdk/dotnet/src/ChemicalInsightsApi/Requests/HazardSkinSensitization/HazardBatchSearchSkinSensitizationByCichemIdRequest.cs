using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.HazardSkinSensitization;

/// <summary>
/// The inputs of the HazardBatchSearchSkinSensitizationByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchSkinSensitizationByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required SkinSensitizationByCichemIdBatchRequest Body { get; init; }
}
