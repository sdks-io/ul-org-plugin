using ChemicalInsightsApi.Core.Validation.Attributes;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureIntake;

/// <summary>
/// The inputs of the ExposureListIntakePrediction operation.
/// </summary>
public sealed record ExposureListIntakePredictionRequest
{
    /// <summary>
    /// Optional response projection. Allowed value: seem3-consensus-histo; Uppercase enum names such as SEEM3_CONSENSUS_HISTO are also accepted. Omit for the paginated full list.
    /// </summary>
    public IntakePredictionListProjection? Projection { get; init; }

    /// <summary>
    /// Maximum records per page (1-10000; default 1000). Ignored for seem3-consensus-histo.
    /// </summary>
    [Minimum(1)]
    [Maximum(10000)]
    public int Limit { get; init; } = 1000;

    /// <summary>
    /// Opaque cursor returned by the preceding page. Ignored for seem3-consensus-histo.
    /// </summary>
    public string? NextCursor { get; init; }
}
