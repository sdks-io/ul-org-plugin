namespace ChemicalInsightsApi.Requests.ChemicalSearch;

/// <summary>
/// The inputs of the ChemicalBatchSearchChemicalByEqual operation.
/// </summary>
public sealed record ChemicalBatchSearchChemicalByEqualRequest
{
    /// <summary>
    /// One complete search term per line; UTF-8 plain text
    /// </summary>
    public required string Body { get; init; }
}
