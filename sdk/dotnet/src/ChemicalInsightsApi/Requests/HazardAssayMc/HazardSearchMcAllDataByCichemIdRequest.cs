namespace ChemicalInsightsApi.Requests.HazardAssayMc;

/// <summary>
/// The inputs of the HazardSearchMcAllDataByCichemId operation.
/// </summary>
public sealed record HazardSearchMcAllDataByCichemIdRequest
{
    /// <summary>
    /// CIChem checksum chemical identifier
    /// </summary>
    public required string CichemId { get; init; }
}
