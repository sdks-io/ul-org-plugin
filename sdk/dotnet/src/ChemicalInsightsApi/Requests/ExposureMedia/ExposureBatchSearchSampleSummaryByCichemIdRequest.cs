using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureMedia;

/// <summary>
/// The inputs of the ExposureBatchSearchSampleSummaryByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchSampleSummaryByCichemIdRequest
{
    /// <summary>
    /// Case-insensitive response projection. Allowed values:
    /// - detail (default): full dataset with all available fields
    /// - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source and medium
    /// </summary>
    public SampleSummaryProjection? Projection { get; init; }

    /// <summary>
    /// Batch request with chemical IDs
    /// </summary>
    public required SampleSummaryBatchRequest Body { get; init; }
}
