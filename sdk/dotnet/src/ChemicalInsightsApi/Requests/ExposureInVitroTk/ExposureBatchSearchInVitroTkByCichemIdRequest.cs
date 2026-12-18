using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureInVitroTk;

/// <summary>
/// The inputs of the ExposureBatchSearchInVitroTkByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchInVitroTkByCichemIdRequest
{
    /// <summary>
    /// Batch search request with CiChem IDs
    /// </summary>
    public required InVitroTkBatchRequest Body { get; init; }
}
