using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureIntake;

/// <summary>
/// The inputs of the ExposureBatchSearchIntakePathwayByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchIntakePathwayByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required IntakePathwayBatchRequest Body { get; init; }
}
