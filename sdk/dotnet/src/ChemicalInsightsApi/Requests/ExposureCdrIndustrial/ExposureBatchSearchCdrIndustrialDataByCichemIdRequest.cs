using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureCdrIndustrial;

/// <summary>
/// The inputs of the ExposureBatchSearchCdrIndustrialDataByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchCdrIndustrialDataByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required CdrIndustrialDataBatchRequest Body { get; init; }
}
