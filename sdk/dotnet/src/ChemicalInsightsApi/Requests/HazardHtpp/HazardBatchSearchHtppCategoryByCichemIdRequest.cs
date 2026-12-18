using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.HazardHtpp;

/// <summary>
/// The inputs of the HazardBatchSearchHtppCategoryByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchHtppCategoryByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required HtppCategoryBatchRequest Body { get; init; }
}
