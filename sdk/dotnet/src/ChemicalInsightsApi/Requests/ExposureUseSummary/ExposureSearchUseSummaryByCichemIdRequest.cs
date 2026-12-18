namespace ChemicalInsightsApi.Requests.ExposureUseSummary;

/// <summary>
/// The inputs of the ExposureSearchUseSummaryByCichemId operation.
/// </summary>
public sealed record ExposureSearchUseSummaryByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Registry of Chemicals Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
