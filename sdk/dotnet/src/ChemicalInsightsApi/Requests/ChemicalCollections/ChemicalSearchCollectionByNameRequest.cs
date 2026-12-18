namespace ChemicalInsightsApi.Requests.ChemicalCollections;

/// <summary>
/// The inputs of the ChemicalSearchCollectionByName operation.
/// </summary>
public sealed record ChemicalSearchCollectionByNameRequest
{
    /// <summary>
    /// Collection name
    /// </summary>
    public required string Name { get; init; }
}
