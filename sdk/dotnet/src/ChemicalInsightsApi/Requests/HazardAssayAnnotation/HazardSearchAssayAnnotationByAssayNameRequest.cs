namespace ChemicalInsightsApi.Requests.HazardAssayAnnotation;

/// <summary>
/// The inputs of the HazardSearchAssayAnnotationByAssayName operation.
/// </summary>
public sealed record HazardSearchAssayAnnotationByAssayNameRequest
{
    /// <summary>
    /// Human-readable assay name (case-insensitive)
    /// </summary>
    public required string AssayName { get; init; }
}
