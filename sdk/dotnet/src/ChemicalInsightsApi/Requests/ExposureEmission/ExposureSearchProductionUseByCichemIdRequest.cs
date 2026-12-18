using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureEmission;

/// <summary>
/// The inputs of the ExposureSearchProductionUseByCichemId operation.
/// </summary>
public sealed record ExposureSearchProductionUseByCichemIdRequest
{
    /// <summary>
    /// Chemical identifier
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Case-insensitive response projection. Values: detail (default), cipher-emission-summary, cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.
    /// </summary>
    public ProductionUseProjection? Projection { get; init; }
}
