namespace ChemicalInsightsApi.Requests.ExposureIviveInVivo;

/// <summary>
/// The inputs of the ExposureSearchIviveInVivoByCichemId operation.
/// </summary>
public sealed record ExposureSearchIviveInVivoByCichemIdRequest
{
    /// <summary>
    /// Internal chemical identifier used by Chemical Insights.
    /// </summary>
    public required string CichemId { get; init; }
}
