namespace ChemicalInsightsApi.Requests.HazardAssaySc;

/// <summary>
/// The inputs of the HazardSearchScSummaryAssayListByCichemId operation.
/// </summary>
public sealed record HazardSearchScSummaryAssayListByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }
}
