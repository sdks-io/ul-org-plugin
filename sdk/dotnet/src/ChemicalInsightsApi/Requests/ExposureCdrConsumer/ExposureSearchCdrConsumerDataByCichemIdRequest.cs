namespace ChemicalInsightsApi.Requests.ExposureCdrConsumer;

/// <summary>
/// The inputs of the ExposureSearchCdrConsumerDataByCichemId operation.
/// </summary>
public sealed record ExposureSearchCdrConsumerDataByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Registry of Chemicals Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
