using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureMedia;

/// <summary>
/// The inputs of the ExposureGetSampleSummaryByCichemId operation.
/// </summary>
public sealed record ExposureGetSampleSummaryByCichemIdRequest
{
    /// <summary>
    /// Chemical identifier
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Case-insensitive response projection. Allowed values:
    /// - detail (default): full dataset with all available fields
    /// - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source and medium
    /// </summary>
    public SampleSummaryProjection? Projection { get; init; }
}
