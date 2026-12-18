namespace ChemicalInsightsApi.Requests.HazardAssayAnnotation;

/// <summary>
/// The inputs of the HazardSearchAssayAnnotationByOfficialSymbol operation.
/// </summary>
public sealed record HazardSearchAssayAnnotationByOfficialSymbolRequest
{
    /// <summary>
    /// Official gene symbol to search for within the semicolon-delimited gene symbol list (case-insensitive, partial match)
    /// </summary>
    public required string Symbol { get; init; }
}
