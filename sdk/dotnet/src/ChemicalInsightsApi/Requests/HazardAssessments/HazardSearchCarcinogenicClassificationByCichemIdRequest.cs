namespace ChemicalInsightsApi.Requests.HazardAssessments;

/// <summary>
/// The inputs of the HazardSearchCarcinogenicClassificationByCichemId operation.
/// </summary>
public sealed record HazardSearchCarcinogenicClassificationByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Unique Chemical ID
    /// </summary>
    public required string CichemId { get; init; }
}
