using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureFunctionalUse;

/// <summary>
/// The inputs of the ExposureBatchSearchCollectedFunctionalUseByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required FunctionalUseBatchRequest Body { get; init; }
}
