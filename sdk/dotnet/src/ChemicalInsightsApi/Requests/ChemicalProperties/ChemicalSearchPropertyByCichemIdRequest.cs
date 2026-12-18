using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ChemicalProperties;

/// <summary>
/// The inputs of the ChemicalSearchPropertyByCichemId operation.
/// </summary>
public sealed record ChemicalSearchPropertyByCichemIdRequest
{
    /// <summary>
    /// Chemical identifier (cichem_id)
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Case-insensitive optional projection. Allowed value: cipher-chem-props. If omitted, the raw rows are returned.
    /// </summary>
    public ChemicalPropertiesProjection? Projection { get; init; }
}
