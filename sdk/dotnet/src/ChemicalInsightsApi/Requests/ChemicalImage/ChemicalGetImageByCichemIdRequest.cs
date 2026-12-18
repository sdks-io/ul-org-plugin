using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.ChemicalImage;

/// <summary>
/// The inputs of the ChemicalGetImageByCichemId operation.
/// </summary>
public sealed record ChemicalGetImageByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Chemical id
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Case-insensitive image type. Allowed values: png, svg.
    /// </summary>
    public ImageType? Type { get; init; }
}
