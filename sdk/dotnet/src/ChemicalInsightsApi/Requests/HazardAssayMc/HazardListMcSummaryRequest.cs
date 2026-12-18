using ChemicalInsightsApi.Core.Validation.Attributes;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardAssayMc;

/// <summary>
/// The inputs of the HazardListMcSummary operation.
/// </summary>
public sealed record HazardListMcSummaryRequest
{
    /// <summary>
    /// Response projection. When omitted, the paginated full list is returned. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection is treated as omitted.
    /// </summary>
    public McSummaryProjection? Projection { get; init; }

    /// <summary>
    /// Maximum records per page (1–10000; default 1000). Only applies when projection is not supplied.
    /// </summary>
    [Minimum(1)]
    [Maximum(10000)]
    public int Limit { get; init; } = 1000;

    /// <summary>
    /// Opaque cursor returned by the preceding page. Only applies when projection is not supplied.
    /// </summary>
    public string? NextCursor { get; init; }
}
