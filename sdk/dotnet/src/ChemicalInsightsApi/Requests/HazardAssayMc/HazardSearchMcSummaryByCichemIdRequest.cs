namespace ChemicalInsightsApi.Requests.HazardAssayMc;

/// <summary>
/// The inputs of the HazardSearchMcSummaryByCichemId operation.
/// </summary>
public sealed record HazardSearchMcSummaryByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }
}
