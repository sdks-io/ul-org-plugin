namespace ChemicalInsightsApi.Requests.ExposureUseDefinitions;

/// <summary>
/// The inputs of the ExposureSearchFunctionCategoryDefinitionByFunctionCategory operation.
/// </summary>
public sealed record ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest
{
    /// <summary>
    /// The chemical function category to search for
    /// </summary>
    public required string FunctionCategory { get; init; }
}
