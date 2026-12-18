using ChemicalInsightsApi.Core.Validation.Attributes;

namespace ChemicalInsightsApi.Requests.HazardAssessments;

/// <summary>
/// The inputs of the HazardListCarcinogenicClassification operation.
/// </summary>
public sealed record HazardListCarcinogenicClassificationRequest
{
    /// <summary>
    /// Maximum records per page (1–10000; default 1000)
    /// </summary>
    [Minimum(1)]
    [Maximum(10000)]
    public int Limit { get; init; } = 1000;

    /// <summary>
    /// Opaque cursor returned by the preceding page
    /// </summary>
    public string? NextCursor { get; init; }
}
