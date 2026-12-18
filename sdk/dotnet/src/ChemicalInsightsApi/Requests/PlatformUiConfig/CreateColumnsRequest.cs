using System.Collections.Generic;
using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.PlatformUiConfig;

/// <summary>
/// The inputs of the CreateColumns operation.
/// </summary>
public sealed record CreateColumnsRequest
{
    /// <summary>
    /// Unique logical identifier for the parent grid.
    /// </summary>
    public required string GridKey { get; init; }

    /// <summary>
    /// Non-empty array of column definitions to create.
    /// </summary>
    public required IReadOnlyList<GridColumnConfigRequest> Body { get; init; }
}
