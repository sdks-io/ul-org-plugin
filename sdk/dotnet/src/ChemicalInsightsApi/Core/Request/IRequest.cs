using System.Net.Http;

namespace ChemicalInsightsApi.Core.Request;

internal interface IRequest
{
    HttpContent? Get();

    bool CanRetry { get; }
}
