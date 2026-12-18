namespace ChemicalInsightsApi.Requests.ExposureIntake;

/// <summary>
/// The inputs of the ExposureSearchIntakePathwayByCichemId operation.
/// </summary>
public sealed record ExposureSearchIntakePathwayByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Chemical Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
