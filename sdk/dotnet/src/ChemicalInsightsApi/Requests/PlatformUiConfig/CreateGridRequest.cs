using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.PlatformUiConfig;

/// <summary>
/// The inputs of the CreateGrid operation.
/// </summary>
public sealed record CreateGridRequest
{
    /// <summary>
    /// Grid configuration to create.
    /// </summary>
    public required GridConfigRequest Body { get; init; }
}
