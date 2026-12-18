namespace ChemicalInsightsApi.Requests.HazardAssaySc;

/// <summary>
/// The inputs of the HazardSearchScAllDataByCichemId operation.
/// </summary>
public sealed record HazardSearchScAllDataByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }
}
