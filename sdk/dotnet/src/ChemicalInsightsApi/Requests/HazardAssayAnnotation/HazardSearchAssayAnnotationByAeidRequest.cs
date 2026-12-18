namespace ChemicalInsightsApi.Requests.HazardAssayAnnotation;

/// <summary>
/// The inputs of the HazardSearchAssayAnnotationByAeid operation.
/// </summary>
public sealed record HazardSearchAssayAnnotationByAeidRequest
{
    /// <summary>
    /// invitrodb assay endpoint id (aeid)
    /// </summary>
    public required int Aeid { get; init; }
}
