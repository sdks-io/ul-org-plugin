namespace ChemicalInsightsApi.Requests.HazardAssayBioactivity;

/// <summary>
/// The inputs of the HazardSearchMinimumBioactivityByCichemId operation.
/// </summary>
public sealed record HazardSearchMinimumBioactivityByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }
}
