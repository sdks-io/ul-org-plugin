namespace ChemicalInsightsApi.Requests.ExposureProducts;

/// <summary>
/// The inputs of the ExposureSearchProductCompositionByCichemId operation.
/// </summary>
public sealed record ExposureSearchProductCompositionByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Registry of Chemicals Identifier
    /// </summary>
    public required string CichemId { get; init; }
}
