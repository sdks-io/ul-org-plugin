using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureProducts;

/// <summary>
/// The inputs of the ExposureBatchSearchProductCompositionByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchProductCompositionByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required ProductCompositionBatchRequest Body { get; init; }
}
