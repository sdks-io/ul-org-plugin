using System;
using System.Collections.Generic;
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
using ChemicalInsightsApi.Requests.ExposureHttk;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// High-throughput toxicokinetics (HTTK) data.
/// </summary>
public sealed class ExposureHttk
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ExposureHttk(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch search HTTK data by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="HttkFullResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchHttkByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns toxicokinetic parameters predicted using HTTK models, including chemical half-life and total clearance, for multiple Chemical Insights identifiers.
    /// </remarks>
    public Task<IReadOnlyList<HttkFullResponse>> ExposureBatchSearchHttkByCichemId(ExposureBatchSearchHttkByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/ivive/httk/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<HttkFullResponse>>(),
            ExposureBatchSearchHttkByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search HTTK data by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="HttkFullResponse"/> of <see cref="ExposureBatchSearchHttkByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns toxicokinetic parameters predicted using HTTK models, including chemical half-life and total clearance, for multiple Chemical Insights identifiers.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<HttkFullResponse>, ExposureBatchSearchHttkByCichemIdError>> ExposureBatchSearchHttkByCichemIdAsResult(ExposureBatchSearchHttkByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/ivive/httk/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<HttkFullResponse>>(),
            ExposureBatchSearchHttkByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List HTTK records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="HttkListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListHttkError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full HTTK records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<HttkListResponse> ExposureListHttk(ExposureListHttkRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/ivive/httk"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<HttkListResponse>(),
            ExposureListHttkError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List HTTK records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="HttkListResponse"/> of <see cref="ExposureListHttkError"/> instance.</returns>
    /// <remarks>
    /// Returns full HTTK records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<HttkListResponse, ExposureListHttkError>> ExposureListHttkAsResult(ExposureListHttkRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/ivive/httk"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<HttkListResponse>(),
            ExposureListHttkError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search HTTK data by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="HttkFullResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchHttkByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns toxicokinetic parameters predicted using HTTK models, including chemical half-life and total clearance, for a specific Chemical Insights identifier.
    /// </remarks>
    public Task<IReadOnlyList<HttkFullResponse>> ExposureSearchHttkByCichemId(ExposureSearchHttkByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/ivive/httk/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<HttkFullResponse>>(),
            ExposureSearchHttkByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search HTTK data by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="HttkFullResponse"/> of <see cref="ExposureSearchHttkByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns toxicokinetic parameters predicted using HTTK models, including chemical half-life and total clearance, for a specific Chemical Insights identifier.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<HttkFullResponse>, ExposureSearchHttkByCichemIdError>> ExposureSearchHttkByCichemIdAsResult(ExposureSearchHttkByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/ivive/httk/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<HttkFullResponse>>(),
            ExposureSearchHttkByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
