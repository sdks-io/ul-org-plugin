namespace ChemicalInsightsApi.Requests.ChemicalSearch;

/// <summary>
/// The inputs of the ChemicalSearchChemicalByEqual operation.
/// </summary>
public sealed record ChemicalSearchChemicalByEqualRequest
{
    /// <summary>
    /// Search word
    /// </summary>
    public required string Word { get; init; }
}
