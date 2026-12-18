namespace ChemicalInsightsApi.Requests.HazardAssayMc;

/// <summary>
/// The inputs of the HazardSearchMcAllDataByAeid operation.
/// </summary>
public sealed record HazardSearchMcAllDataByAeidRequest
{
    /// <summary>
    /// invitrodb assay endpoint id (aeid)
    /// </summary>
    public required long Aeid { get; init; }
}
