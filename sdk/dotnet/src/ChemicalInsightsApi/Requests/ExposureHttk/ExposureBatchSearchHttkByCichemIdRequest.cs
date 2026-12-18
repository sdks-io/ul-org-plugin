using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureHttk;

/// <summary>
/// The inputs of the ExposureBatchSearchHttkByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchHttkByCichemIdRequest
{
    /// <summary>
    /// Batch search request with CiChem IDs
    /// </summary>
    public required HttkBatchRequest Body { get; init; }
}
