namespace ChemicalInsightsApi.Requests.HazardAssayMc;

/// <summary>
/// The inputs of the HazardSearchMcSummaryAssayListByName operation.
/// </summary>
public sealed record HazardSearchMcSummaryAssayListByNameRequest
{
    /// <summary>
    /// Assay collection (list) name search term (case-insensitive partial match)
    /// </summary>
    public required string AssayListName { get; init; }
}
