using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureProducts;

/// <summary>
/// The inputs of the ExposureBatchSearchProductCategoryByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchProductCategoryByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required ProductCategoryBatchRequest Body { get; init; }
}
