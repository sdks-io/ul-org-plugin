namespace ChemicalInsightsApi.Requests.PlatformUiConfig;

/// <summary>
/// The inputs of the GetByGridKey operation.
/// </summary>
public sealed record GetByGridKeyRequest
{
    /// <summary>
    /// Unique logical identifier for the grid (ui_grid.grid_key).
    /// </summary>
    public required string GridKey { get; init; }
}
