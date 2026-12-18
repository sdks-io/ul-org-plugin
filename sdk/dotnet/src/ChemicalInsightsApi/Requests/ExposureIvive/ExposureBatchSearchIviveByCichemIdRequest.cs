using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureIvive;

/// <summary>
/// The inputs of the ExposureBatchSearchIviveByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchIviveByCichemIdRequest
{
    /// <summary>
    /// Batch search request with CiChem IDs
    /// </summary>
    public required IviveBatchRequest Body { get; init; }
}
