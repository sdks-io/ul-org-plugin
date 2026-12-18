namespace ChemicalInsightsApi.Requests.ExposureUseDefinitions;

/// <summary>
/// The inputs of the ExposureSearchListPresenceKeywordDefinitionByKeyword operation.
/// </summary>
public sealed record ExposureSearchListPresenceKeywordDefinitionByKeywordRequest
{
    /// <summary>
    /// The list presence keyword to search for (exact match)
    /// </summary>
    public required string Keyword { get; init; }
}
