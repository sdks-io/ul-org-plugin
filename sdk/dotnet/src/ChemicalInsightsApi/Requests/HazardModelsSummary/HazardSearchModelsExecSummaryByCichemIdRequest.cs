namespace ChemicalInsightsApi.Requests.HazardModelsSummary;

/// <summary>
/// The inputs of the HazardSearchModelsExecSummaryByCichemId operation.
/// </summary>
public sealed record HazardSearchModelsExecSummaryByCichemIdRequest
{
    /// <summary>
    /// Chemical identifier
    /// </summary>
    public required string CichemId { get; init; }
}
