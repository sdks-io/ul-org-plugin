namespace ChemicalInsightsApi.Requests.HazardAssaySc;

/// <summary>
/// The inputs of the HazardSearchScSummaryAssayListById operation.
/// </summary>
public sealed record HazardSearchScSummaryAssayListByIdRequest
{
    /// <summary>
    /// invitrodb assay list (collection) id
    /// </summary>
    public required int AssayListId { get; init; }
}
