namespace ChemicalInsightsApi.Requests.ExposureProducts;

/// <summary>
/// The inputs of the ExposureSearchProductCategoryByCichemId operation.
/// </summary>
public sealed record ExposureSearchProductCategoryByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Registry of Chemicals Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
