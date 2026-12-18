namespace ChemicalInsightsApi.Requests.ExposureCdrIndustrial;

/// <summary>
/// The inputs of the ExposureSearchCdrIndustrialDataByCichemId operation.
/// </summary>
public sealed record ExposureSearchCdrIndustrialDataByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Registry of Chemicals Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
