namespace ChemicalInsightsApi.Requests.HazardAssaySc;

/// <summary>
/// The inputs of the HazardSearchScRepresentativeSampleByCichemId operation.
/// </summary>
public sealed record HazardSearchScRepresentativeSampleByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }
}
