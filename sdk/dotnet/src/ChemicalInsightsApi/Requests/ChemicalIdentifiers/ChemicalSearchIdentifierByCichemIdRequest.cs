using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ChemicalIdentifiers;

/// <summary>
/// The inputs of the ChemicalSearchIdentifierByCichemId operation.
/// </summary>
public sealed record ChemicalSearchIdentifierByCichemIdRequest
{
    /// <summary>
    /// Chemical cichem id
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Case-insensitive response projection. Allowed values: full, header, synonyms.
    /// </summary>
    public ChemicalIdentifierProjection? Projection { get; init; }
}
