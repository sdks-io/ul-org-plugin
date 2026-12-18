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
using ChemicalInsightsApi.Requests.ChemicalDetails;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Chemical details lookup by identifier.
/// </summary>
public sealed class ChemicalDetails
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ChemicalDetails(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch search chemical details by cichem ids
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ChemicalDetailLookupResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalBatchSearchDetailByCichemIdError"/> when the server returns an error response.</exception>
    public Task<ChemicalDetailLookupResponse> ChemicalBatchSearchDetailByCichemId(ChemicalBatchSearchDetailByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/details/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<ChemicalDetailLookupResponse>(),
            ChemicalBatchSearchDetailByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search chemical details by cichem ids
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ChemicalDetailLookupResponse"/> of <see cref="ChemicalBatchSearchDetailByCichemIdError"/> instance.</returns>
    public Task<ApiResult<ChemicalDetailLookupResponse, ChemicalBatchSearchDetailByCichemIdError>> ChemicalBatchSearchDetailByCichemIdAsResult(ChemicalBatchSearchDetailByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/details/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<ChemicalDetailLookupResponse>(),
            ChemicalBatchSearchDetailByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List chemical details
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ChemicalDetailListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalListDetailError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ChemicalDetailListResponse> ChemicalListDetail(ChemicalListDetailRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/details"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalDetailListResponse>(),
            ChemicalListDetailError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List chemical details
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ChemicalDetailListResponse"/> of <see cref="ChemicalListDetailError"/> instance.</returns>
    /// <remarks>
    /// Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<ChemicalDetailListResponse, ChemicalListDetailError>> ChemicalListDetailAsResult(ChemicalListDetailRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/details"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalDetailListResponse>(),
            ChemicalListDetailError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search chemical details by cichem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ChemicalDetailLookupResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalSearchDetailByCichemIdError"/> when the server returns an error response.</exception>
    public Task<ChemicalDetailLookupResponse> ChemicalSearchDetailByCichemId(ChemicalSearchDetailByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/details/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalDetailLookupResponse>(),
            ChemicalSearchDetailByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search chemical details by cichem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ChemicalDetailLookupResponse"/> of <see cref="ChemicalSearchDetailByCichemIdError"/> instance.</returns>
    public Task<ApiResult<ChemicalDetailLookupResponse, ChemicalSearchDetailByCichemIdError>> ChemicalSearchDetailByCichemIdAsResult(ChemicalSearchDetailByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/details/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalDetailLookupResponse>(),
            ChemicalSearchDetailByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
