using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureEmission;

/// <summary>
/// The inputs of the ExposureSearchPredictedEmissionByCichemId operation.
/// </summary>
public sealed record ExposureSearchPredictedEmissionByCichemIdRequest
{
    /// <summary>
    /// Chemical identifier
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
    /// </summary>
    public EmissionProjection? Projection { get; init; }
}
