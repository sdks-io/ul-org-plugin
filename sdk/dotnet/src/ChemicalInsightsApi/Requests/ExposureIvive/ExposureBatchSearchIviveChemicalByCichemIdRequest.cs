using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ExposureIvive;

/// <summary>
/// The inputs of the ExposureBatchSearchIviveChemicalByCichemId operation.
/// </summary>
public sealed record ExposureBatchSearchIviveChemicalByCichemIdRequest
{
    /// <summary>
    /// Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with display-formatted values). Case-insensitive. Default: detail.
    /// </summary>
    public IviveChemicalProjection? Projection { get; init; }

    /// <summary>
    /// Batch search request with cichem_id values. The cipher-ivive-chemicals projection uses property-specific ordering.
    /// </summary>
    public required IviveChemicalBatchRequest Body { get; init; }
}
