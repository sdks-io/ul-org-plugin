namespace ChemicalInsightsApi.Requests.HazardSkinSensitization;

/// <summary>
/// The inputs of the HazardSearchSkinSensitizationByCichemId operation.
/// </summary>
public sealed record HazardSearchSkinSensitizationByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Unique Chemical ID
    /// </summary>
    public required string CichemId { get; init; }
}
