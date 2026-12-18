using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureMedia;

/// <summary>
/// The inputs of the ExposureBatchSearchStudyDetectionByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchStudyDetectionByCichemIdRequest
{
    /// <summary>
    /// Case-insensitive response projection. Allowed values:
    /// - detail (default): full projection with all available fields
    /// - cipher-grp-pop-by-source: aggregated study counts by source and medium
    /// - cipher-grp-pop-by-country: aggregated study counts by country and medium
    /// </summary>
    public StudyDetectionProjection? Projection { get; init; }

    /// <summary>
    /// Batch request with chemical IDs
    /// </summary>
    public required StudyDetectionBatchRequest Body { get; init; }
}
