using ChemicalInsightsApi.Core.Validation.Attributes;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ChemicalCollections;

/// <summary>
/// The inputs of the ChemicalListCollection operation.
/// </summary>
public sealed record ChemicalListCollectionRequest
{
    /// <summary>
    /// Case-insensitive response projection. Allowed values: standard, full, cipher-chm-cols-histo, cipher-chm-cols, cipher-exp-cols, cipher-exp-cols-histo, cipher-exp-thmb, cipher-hzd-cols-histo, cipher-hzd-cols, cipher-hzd-thmb, cipher-tk-cols-histo, cipher-tk-cols, cipher-tk-thmb.
    /// </summary>
    public CollectionCatalogProjection? Projection { get; init; }

    /// <summary>
    /// List branch only: maximum records per page (1–10000; default 1000)
    /// </summary>
    [Minimum(1)]
    [Maximum(10000)]
    public int Limit { get; init; } = 1000;

    /// <summary>
    /// List branch only: opaque cursor returned by the preceding page
    /// </summary>
    public string? NextCursor { get; init; }
}
