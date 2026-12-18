using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureCdrConsumer;

/// <summary>
/// The inputs of the ExposureBatchSearchCdrConsumerDataByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchCdrConsumerDataByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required CdrConsumerDataBatchRequest Body { get; init; }
}
