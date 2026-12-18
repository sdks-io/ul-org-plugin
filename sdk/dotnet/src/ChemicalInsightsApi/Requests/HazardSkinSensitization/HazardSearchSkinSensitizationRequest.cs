namespace ChemicalInsightsApi.Requests.HazardSkinSensitization;

/// <summary>
/// The inputs of the HazardSearchSkinSensitization operation.
/// </summary>
public sealed record HazardSearchSkinSensitizationRequest
{
    /// <summary>
    /// Chemical Insights Unique Chemical ID
    /// </summary>
    public required string CichemId { get; init; }
}
