namespace ChemicalInsightsApi.Requests.ExposureInVitroTk;

/// <summary>
/// The inputs of the ExposureSearchInVitroTkByCichemId operation.
/// </summary>
public sealed record ExposureSearchInVitroTkByCichemIdRequest
{
    /// <summary>
    /// Internal chemical identifier used by Chemical Insights.
    /// </summary>
    public required string CichemId { get; init; }
}
