using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureIntake;

/// <summary>
/// The inputs of the ExposureBatchSearchIntakePredictionByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchIntakePredictionByCichemIdRequest
{
    /// <summary>
    /// Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary, probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd for every requested CiChem ID. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A whitespace-only projection defaults to detail.
    /// </summary>
    public IntakePredictionLookupProjection? Projection { get; init; }

    /// <summary>
    /// Batch lookup request body containing one or more CiChem IDs
    /// </summary>
    public required IntakePredictionBatchRequest Body { get; init; }
}
