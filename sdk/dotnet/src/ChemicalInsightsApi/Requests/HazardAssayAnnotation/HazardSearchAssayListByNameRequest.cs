namespace ChemicalInsightsApi.Requests.HazardAssayAnnotation;

/// <summary>
/// The inputs of the HazardSearchAssayListByName operation.
/// </summary>
public sealed record HazardSearchAssayListByNameRequest
{
    /// <summary>
    /// Assay collection (list) name (case-insensitive)
    /// </summary>
    public required string Name { get; init; }
}
