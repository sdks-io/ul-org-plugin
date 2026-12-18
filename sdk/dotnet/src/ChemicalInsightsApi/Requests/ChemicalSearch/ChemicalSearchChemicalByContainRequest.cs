namespace ChemicalInsightsApi.Requests.ChemicalSearch;

/// <summary>
/// The inputs of the ChemicalSearchChemicalByContain operation.
/// </summary>
public sealed record ChemicalSearchChemicalByContainRequest
{
    /// <summary>
    /// Search word
    /// </summary>
    public required string Word { get; init; }
}
