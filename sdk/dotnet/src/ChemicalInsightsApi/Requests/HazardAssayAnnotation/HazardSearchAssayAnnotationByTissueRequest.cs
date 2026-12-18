namespace ChemicalInsightsApi.Requests.HazardAssayAnnotation;

/// <summary>
/// The inputs of the HazardSearchAssayAnnotationByTissue operation.
/// </summary>
public sealed record HazardSearchAssayAnnotationByTissueRequest
{
    /// <summary>
    /// Tissue of origin for the assay system (case-insensitive)
    /// </summary>
    public required string Tissue { get; init; }
}
