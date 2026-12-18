namespace ChemicalInsightsApi.Requests.ExposureMedia;

/// <summary>
/// The inputs of the ExposureGetMediaByCichemId operation.
/// </summary>
public sealed record ExposureGetMediaByCichemIdRequest
{
    /// <summary>
    /// CICHEM identifier
    /// </summary>
    public required string CichemId { get; init; }
}
