namespace ChemicalInsightsApi.Requests.ExposureHttk;

/// <summary>
/// The inputs of the ExposureSearchHttkByCichemId operation.
/// </summary>
public sealed record ExposureSearchHttkByCichemIdRequest
{
    /// <summary>
    /// Internal chemical identifier used by Chemical Insights.
    /// </summary>
    public required string CichemId { get; init; }
}
