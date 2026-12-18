namespace ChemicalInsightsApi.Requests.ChemicalDetails;

/// <summary>
/// The inputs of the ChemicalSearchDetailByCichemId operation.
/// </summary>
public sealed record ChemicalSearchDetailByCichemIdRequest
{
    /// <summary>
    /// Chemical cichem id
    /// </summary>
    public required string CichemId { get; init; }
}
