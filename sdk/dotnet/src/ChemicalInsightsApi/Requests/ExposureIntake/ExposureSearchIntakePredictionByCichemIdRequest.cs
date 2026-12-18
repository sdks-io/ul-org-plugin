using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureIntake;

/// <summary>
/// The inputs of the ExposureSearchIntakePredictionByCichemId operation.
/// </summary>
public sealed record ExposureSearchIntakePredictionByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Chemical Identifier
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary, probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd as a plain array; returns [] if no pathways exist. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A whitespace-only projection defaults to detail.
    /// </summary>
    public IntakePredictionLookupProjection? Projection { get; init; }
}
