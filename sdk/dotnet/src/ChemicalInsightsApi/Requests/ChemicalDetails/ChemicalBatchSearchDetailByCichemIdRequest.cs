using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ChemicalDetails;

/// <summary>
/// The inputs of the ChemicalBatchSearchDetailByCichemId operation.
/// </summary>
public sealed record ChemicalBatchSearchDetailByCichemIdRequest
{
    /// <summary>
    /// Batch lookup request by cichem_id
    /// </summary>
    public required ChemicalDetailByCichemIdBatchRequest Body { get; init; }
}
