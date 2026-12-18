namespace ChemicalInsightsApi.Requests.HazardAssayAnnotation;

/// <summary>
/// The inputs of the HazardSearchAssayAnnotationByNcbiTaxonId operation.
/// </summary>
public sealed record HazardSearchAssayAnnotationByNcbiTaxonIdRequest
{
    /// <summary>
    /// NCBI taxonomy id of the assay organism
    /// </summary>
    public required int NcbiTaxonId { get; init; }
}
