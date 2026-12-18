namespace ChemicalInsightsApi.Requests.HazardAssayMc;

/// <summary>
/// The inputs of the HazardSearchMcRepresentativeSampleByAeid operation.
/// </summary>
public sealed record HazardSearchMcRepresentativeSampleByAeidRequest
{
    /// <summary>
    /// invitrodb assay endpoint id (aeid)
    /// </summary>
    public required long Aeid { get; init; }
}
