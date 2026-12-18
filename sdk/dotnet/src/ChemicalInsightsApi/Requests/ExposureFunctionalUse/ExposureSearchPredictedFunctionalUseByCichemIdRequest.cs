namespace ChemicalInsightsApi.Requests.ExposureFunctionalUse;

/// <summary>
/// The inputs of the ExposureSearchPredictedFunctionalUseByCichemId operation.
/// </summary>
public sealed record ExposureSearchPredictedFunctionalUseByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Chemical Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
