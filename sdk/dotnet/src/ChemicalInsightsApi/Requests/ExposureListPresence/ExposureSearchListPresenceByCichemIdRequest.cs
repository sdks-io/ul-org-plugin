namespace ChemicalInsightsApi.Requests.ExposureListPresence;

/// <summary>
/// The inputs of the ExposureSearchListPresenceByCichemId operation.
/// </summary>
public sealed record ExposureSearchListPresenceByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Registry of Chemicals Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
