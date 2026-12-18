using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureEmission;

/// <summary>
/// The inputs of the ExposureBatchSearchProductionUseByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchProductionUseByCichemIdRequest
{
    /// <summary>
    /// Case-insensitive response projection. Values: detail (default), cipher-emission-summary, cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.
    /// </summary>
    public ProductionUseProjection? Projection { get; init; }

    /// <summary>
    /// Batch request with chemical IDs
    /// </summary>
    public required EmissionCichemIdBatchRequest Body { get; init; }
}
