using ChemicalInsightsApi.Models;

namespace ChemicalInsightsApi.Requests.PlatformApiKeys;

/// <summary>
/// The inputs of the RequestApiKey operation.
/// </summary>
public sealed record RequestApiKeyRequest
{
    /// <summary>
    /// Requester details.
    /// </summary>
    public required ApiKeyRequest Body { get; init; }
}
