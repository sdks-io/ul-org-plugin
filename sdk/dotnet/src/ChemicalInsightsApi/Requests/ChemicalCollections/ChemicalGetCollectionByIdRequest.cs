namespace ChemicalInsightsApi.Requests.ChemicalCollections;

/// <summary>
/// The inputs of the ChemicalGetCollectionById operation.
/// </summary>
public sealed record ChemicalGetCollectionByIdRequest
{
    /// <summary>
    /// Public collection identifier backed by the collection_id column
    /// </summary>
    public required long Id { get; init; }
}
