namespace ChemicalInsightsApi.Requests.HazardHtpp;

/// <summary>
/// The inputs of the HazardSearchHtppCategoryByCichemId operation.
/// </summary>
public sealed record HazardSearchHtppCategoryByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Unique Chemical ID
    /// </summary>
    public required string CichemId { get; init; }
}
