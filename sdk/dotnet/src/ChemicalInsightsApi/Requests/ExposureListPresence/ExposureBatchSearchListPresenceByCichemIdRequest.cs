using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ExposureListPresence;

/// <summary>
/// The inputs of the ExposureBatchSearchListPresenceByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchListPresenceByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required ListPresenceBatchRequest Body { get; init; }
}
