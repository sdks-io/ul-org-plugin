using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.HazardAssessments;

/// <summary>
/// The inputs of the HazardBatchSearchCarcinogenicClassificationByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchCarcinogenicClassificationByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required CarcinogenicClassificationBatchByCichemIdRequest Body { get; init; }
}
