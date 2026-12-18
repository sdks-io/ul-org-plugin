namespace ChemicalInsightsApi.Requests.HazardAssaySc;

/// <summary>
/// The inputs of the HazardSearchScRepresentativeSampleByAeid operation.
/// </summary>
public sealed record HazardSearchScRepresentativeSampleByAeidRequest
{
    /// <summary>
    /// invitrodb assay endpoint id (aeid)
    /// </summary>
    public required long Aeid { get; init; }
}
