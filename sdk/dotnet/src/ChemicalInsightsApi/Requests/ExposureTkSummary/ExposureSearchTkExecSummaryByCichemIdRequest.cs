namespace ChemicalInsightsApi.Requests.ExposureTkSummary;

/// <summary>
/// The inputs of the ExposureSearchTkExecSummaryByCichemId operation.
/// </summary>
public sealed record ExposureSearchTkExecSummaryByCichemIdRequest
{
    /// <summary>
    /// Chemical identifier
    /// </summary>
    public required string CichemId { get; init; }
}
