namespace ChemicalInsightsApi.Requests.HazardAssaySc;

/// <summary>
/// The inputs of the HazardSearchScSummaryAssayListByName operation.
/// </summary>
public sealed record HazardSearchScSummaryAssayListByNameRequest
{
    /// <summary>
    /// Assay collection (list) name search term (case-insensitive partial match)
    /// </summary>
    public required string AssayListName { get; init; }
}
