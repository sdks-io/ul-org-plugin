using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureIvive;

/// <summary>
/// The inputs of the ExposureSearchIviveChemicalByCichemId operation.
/// </summary>
public sealed record ExposureSearchIviveChemicalByCichemIdRequest
{
    /// <summary>
    /// Internal chemical identifier used by Chemical Insights.
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with display-formatted values). Case-insensitive. Default: detail.
    /// </summary>
    public IviveChemicalProjection? Projection { get; init; }
}
