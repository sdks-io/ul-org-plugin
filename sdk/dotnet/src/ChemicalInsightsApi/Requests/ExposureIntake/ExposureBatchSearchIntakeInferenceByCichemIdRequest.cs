using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureIntake;

/// <summary>
/// The inputs of the ExposureBatchSearchIntakeInferenceByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchIntakeInferenceByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request body containing one or more CiChem IDs
    /// </summary>
    public required IntakeInferenceBatchRequest Body { get; init; }
}
