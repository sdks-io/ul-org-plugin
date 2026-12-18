using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.ChemicalCollections;

/// <summary>
/// The inputs of the ChemicalBatchSearchCollectionChemicalByCollectionGroups operation.
/// </summary>
public sealed record ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest
{
    /// <summary>
    /// Collection groups. Collection ids are unioned within each group and the resulting groups are intersected.
    /// </summary>
    public required CollectionChemicalIntegrateRequest Body { get; init; }
}
