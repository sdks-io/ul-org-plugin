namespace ChemicalInsightsApi.Requests.HazardAssayMc;

/// <summary>
/// The inputs of the HazardSearchMcSummaryAssayListById operation.
/// </summary>
public sealed record HazardSearchMcSummaryAssayListByIdRequest
{
    /// <summary>
    /// invitrodb assay list (collection) id
    /// </summary>
    public required int AssayListId { get; init; }
}
