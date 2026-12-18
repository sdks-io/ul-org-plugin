namespace ChemicalInsightsApi.Requests.HazardAssaySc;

/// <summary>
/// The inputs of the HazardSearchScSummaryByCichemId operation.
/// </summary>
public sealed record HazardSearchScSummaryByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }
}
