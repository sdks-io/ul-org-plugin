using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureIviveInVivo;

/// <summary>
/// The inputs of the ExposureBatchSearchIviveInVivoByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchIviveInVivoByCichemIdRequest
{
    /// <summary>
    /// Batch search request with CiChem IDs
    /// </summary>
    public required IviveInVivoBatchRequest Body { get; init; }
}
