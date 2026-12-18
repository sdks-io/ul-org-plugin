namespace ChemicalInsightsApi.Requests.HazardAssayMc;

/// <summary>
/// The inputs of the HazardSearchMcSummaryAssayListByCichemId operation.
/// </summary>
public sealed record HazardSearchMcSummaryAssayListByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }
}
