using System;
using System.Net.Http;
using System.Threading;
using System.Threading.Tasks;
using ChemicalInsightsApi.Core;
using ChemicalInsightsApi.Core.Authentication;
using ChemicalInsightsApi.Core.Exceptions;
using ChemicalInsightsApi.Core.Models;
using ChemicalInsightsApi.Core.Request;
using ChemicalInsightsApi.Core.Response;
using ChemicalInsightsApi.Errors;
using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Requests.PlatformApiKeys;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Request an API key. Approved keys are sent in the x-api-key header; requests are reviewed by an administrator.
/// </summary>
public sealed class PlatformApiKeys
{
    private readonly RawClient _rawClient;
    private readonly Server _server;

    internal PlatformApiKeys(RawClient rawClient, Server server)
    {
        _rawClient = rawClient;
        _server = server;
    }

    /// <summary>
    /// Request an API key
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiKeyRequestResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="RequestApiKeyError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Records a request in ci_api.api_keys with status submitted. An administrator reviews the request and approves it. The key is never returned by this endpoint. Only one request is accepted per email address. This endpoint does not require an API key.
    /// </remarks>
    public Task<ApiKeyRequestResponse> RequestApiKey(RequestApiKeyRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/apikey/request"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<ApiKeyRequestResponse>(),
            RequestApiKeyError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Request an API key
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ApiKeyRequestResponse"/> of <see cref="RequestApiKeyError"/> instance.</returns>
    /// <remarks>
    /// Records a request in ci_api.api_keys with status submitted. An administrator reviews the request and approves it. The key is never returned by this endpoint. Only one request is accepted per email address. This endpoint does not require an API key.
    /// </remarks>
    public Task<ApiResult<ApiKeyRequestResponse, RequestApiKeyError>> RequestApiKeyAsResult(RequestApiKeyRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/apikey/request"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<ApiKeyRequestResponse>(),
            RequestApiKeyError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);
}
