namespace ChemicalInsightsApi.Requests.ExposureIntake;

/// <summary>
/// The inputs of the ExposureSearchIntakeSummaryByCichemId operation.
/// </summary>
public sealed record ExposureSearchIntakeSummaryByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Registry of Chemicals Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
