using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureEmission;

/// <summary>
/// The inputs of the ExposureBatchSearchPredictedEmissionByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchPredictedEmissionByCichemIdRequest
{
    /// <summary>
    /// Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
    /// </summary>
    public EmissionProjection? Projection { get; init; }

    /// <summary>
    /// Batch request with chemical IDs
    /// </summary>
    public required EmissionCichemIdBatchRequest Body { get; init; }
}
