namespace ChemicalInsightsApi.Requests.ExposureCdrIndustrial;

/// <summary>
/// The inputs of the ExposureSearchCdrIndustrialSummaryByCichemId operation.
/// </summary>
public sealed record ExposureSearchCdrIndustrialSummaryByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Registry of Chemicals Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
