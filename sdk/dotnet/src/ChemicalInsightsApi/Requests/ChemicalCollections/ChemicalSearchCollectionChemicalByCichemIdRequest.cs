using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ChemicalCollections;

/// <summary>
/// The inputs of the ChemicalSearchCollectionChemicalByCichemId operation.
/// </summary>
public sealed record ChemicalSearchCollectionChemicalByCichemIdRequest
{
    /// <summary>
    /// Chemical cichem id
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Case-insensitive response projection. Allowed values: full, chemicaldetails, cipher-chm-cols, cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo, cipher-tk-cols, cipher-tk-cols-histo.
    /// </summary>
    public CollectionChemicalByCichemProjection? Projection { get; init; }
}
