using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureCdrIndustrial;

/// <summary>
/// The inputs of the ExposureBatchSearchCdrIndustrialSummaryByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required CdrIndustrialSummaryBatchRequest Body { get; init; }
}
