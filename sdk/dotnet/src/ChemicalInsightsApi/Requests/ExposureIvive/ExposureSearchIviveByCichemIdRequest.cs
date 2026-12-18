namespace ChemicalInsightsApi.Requests.ExposureIvive;

/// <summary>
/// The inputs of the ExposureSearchIviveByCichemId operation.
/// </summary>
public sealed record ExposureSearchIviveByCichemIdRequest
{
    /// <summary>
    /// Internal chemical identifier used by Chemical Insights.
    /// </summary>
    public required string CichemId { get; init; }
}
