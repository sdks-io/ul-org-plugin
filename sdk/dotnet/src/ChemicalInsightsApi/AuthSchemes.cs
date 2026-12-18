using ChemicalInsightsApi.Core;
using ChemicalInsightsApi.Core.Authentication;
using ChemicalInsightsApi.Core.Authentication.ApiKey;

namespace ChemicalInsightsApi;

internal sealed class AuthSchemes
{
    public IAuthScheme ApiKeyHeader { get; }
    public IAuthScheme ApiKeyQuery { get; }

    public AuthSchemes(ChemicalInsightsApiClientOptions options)
    {
        ApiKeyHeader =
            ApiKeyHeaderScheme.Create(
                "ApiKeyHeader",
                "x-api-key",
                options.ApiKeyHeaderProvider,
                options.ApiKeyHeader ?? EnvironmentVariables.Get("CHEMICAL_INSIGHTS_API_API_KEY_HEADER"));
        ApiKeyQuery =
            ApiKeyQueryScheme.Create(
                "ApiKeyQuery",
                "api_key",
                options.ApiKeyQueryProvider,
                options.ApiKeyQuery ?? EnvironmentVariables.Get("CHEMICAL_INSIGHTS_API_API_KEY_QUERY"));
    }
}
