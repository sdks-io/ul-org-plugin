namespace ChemicalInsightsApi.Requests.ExposureUseDefinitions;

/// <summary>
/// The inputs of the ExposureSearchPucDefinitionByPucShort operation.
/// </summary>
public sealed record ExposureSearchPucDefinitionByPucShortRequest
{
    /// <summary>
    /// The PUC short name to search for (exact match)
    /// </summary>
    public required string PucShort { get; init; }
}
