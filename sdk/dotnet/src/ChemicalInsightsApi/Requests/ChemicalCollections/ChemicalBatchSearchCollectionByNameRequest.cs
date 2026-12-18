using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ChemicalCollections;

/// <summary>
/// The inputs of the ChemicalBatchSearchCollectionByName operation.
/// </summary>
public sealed record ChemicalBatchSearchCollectionByNameRequest
{
    /// <summary>
    /// By-name search request.
    /// </summary>
    public required ChemicalCollectionByNameRequest Body { get; init; }
}
