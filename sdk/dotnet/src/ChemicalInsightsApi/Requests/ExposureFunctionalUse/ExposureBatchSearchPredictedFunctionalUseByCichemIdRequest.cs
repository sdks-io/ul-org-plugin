using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureFunctionalUse;

/// <summary>
/// The inputs of the ExposureBatchSearchPredictedFunctionalUseByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required PredictedFunctionalUseBatchRequest Body { get; init; }
}
