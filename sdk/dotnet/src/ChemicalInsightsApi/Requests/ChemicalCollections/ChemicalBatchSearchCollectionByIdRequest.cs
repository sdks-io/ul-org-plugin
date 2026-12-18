using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ChemicalCollections;

/// <summary>
/// The inputs of the ChemicalBatchSearchCollectionById operation.
/// </summary>
public sealed record ChemicalBatchSearchCollectionByIdRequest
{
    /// <summary>
    /// By-id search request using the public collection_id value.
    /// </summary>
    public required ChemicalCollectionByIdRequest Body { get; init; }
}
