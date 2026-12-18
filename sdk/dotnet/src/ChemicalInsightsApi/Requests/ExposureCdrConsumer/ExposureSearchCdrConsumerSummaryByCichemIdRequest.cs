namespace ChemicalInsightsApi.Requests.ExposureCdrConsumer;

/// <summary>
/// The inputs of the ExposureSearchCdrConsumerSummaryByCichemId operation.
/// </summary>
public sealed record ExposureSearchCdrConsumerSummaryByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Registry of Chemicals Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
