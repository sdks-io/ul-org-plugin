namespace ChemicalInsightsApi.Requests.ExposureFunctionalUse;

/// <summary>
/// The inputs of the ExposureSearchCollectedFunctionalUseByCichemId operation.
/// </summary>
public sealed record ExposureSearchCollectedFunctionalUseByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Chemical Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
