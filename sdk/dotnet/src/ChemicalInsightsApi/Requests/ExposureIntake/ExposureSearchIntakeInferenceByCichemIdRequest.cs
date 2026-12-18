namespace ChemicalInsightsApi.Requests.ExposureIntake;

/// <summary>
/// The inputs of the ExposureSearchIntakeInferenceByCichemId operation.
/// </summary>
public sealed record ExposureSearchIntakeInferenceByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Chemical Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
