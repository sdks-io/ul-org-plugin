using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureCdrConsumer;

/// <summary>
/// The inputs of the ExposureBatchSearchCdrConsumerSummaryByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required CdrConsumerSummaryBatchRequest Body { get; init; }
}
