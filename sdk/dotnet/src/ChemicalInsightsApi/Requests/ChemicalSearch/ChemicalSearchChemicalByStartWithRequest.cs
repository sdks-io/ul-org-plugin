namespace ChemicalInsightsApi.Requests.ChemicalSearch;

/// <summary>
/// The inputs of the ChemicalSearchChemicalByStartWith operation.
/// </summary>
public sealed record ChemicalSearchChemicalByStartWithRequest
{
    /// <summary>
    /// Search word: name, synonym, CASRN, EC number, InChIKey, CI chemical/compound id, DTXSID/DTXCID or a prefix of these. Max 255 characters.
    /// </summary>
    public required string Word { get; init; }

    /// <summary>
    /// Maximum number of records to return. Allowed range: 1..500 (configurable). Default: 100.
    /// </summary>
    public int? Top { get; init; }
}
