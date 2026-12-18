namespace ChemicalInsightsApi.Requests.HazardAssayBioactivity;

/// <summary>
/// The inputs of the HazardSearchBioactivityByAeid operation.
/// </summary>
public sealed record HazardSearchBioactivityByAeidRequest
{
    /// <summary>
    /// invitrodb assay endpoint id (aeid)
    /// </summary>
    public required long Aeid { get; init; }
}
