namespace ChemicalInsightsApi.Requests.HazardAssaySc;

/// <summary>
/// The inputs of the HazardSearchScAllDataByAeid operation.
/// </summary>
public sealed record HazardSearchScAllDataByAeidRequest
{
    /// <summary>
    /// invitrodb assay endpoint id (aeid)
    /// </summary>
    public required long Aeid { get; init; }
}
