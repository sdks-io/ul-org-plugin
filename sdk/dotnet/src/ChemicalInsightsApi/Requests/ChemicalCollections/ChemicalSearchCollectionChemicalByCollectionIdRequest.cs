using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ChemicalCollections;

/// <summary>
/// The inputs of the ChemicalSearchCollectionChemicalByCollectionId operation.
/// </summary>
public sealed record ChemicalSearchCollectionChemicalByCollectionIdRequest
{
    /// <summary>
    /// Collection id
    /// </summary>
    public required long CollectionId { get; init; }

    /// <summary>
    /// Case-insensitive response projection. Allowed values: full, chemicaldetails.
    /// </summary>
    public CollectionChemicalByCollectionProjection? Projection { get; init; }
}
