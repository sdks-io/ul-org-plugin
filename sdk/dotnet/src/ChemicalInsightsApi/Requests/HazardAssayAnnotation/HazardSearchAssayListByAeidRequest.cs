namespace ChemicalInsightsApi.Requests.HazardAssayAnnotation;

/// <summary>
/// The inputs of the HazardSearchAssayListByAeid operation.
/// </summary>
public sealed record HazardSearchAssayListByAeidRequest
{
    /// <summary>
    /// invitrodb assay endpoint id (aeid)
    /// </summary>
    public required int Aeid { get; init; }
}
