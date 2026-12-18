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
using ChemicalInsightsApi.Requests.ExposureIviveInVivo;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// IVIVE in vivo data.
/// </summary>
public sealed class ExposureIviveInVivo
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ExposureIviveInVivo(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch search in vivo data by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IviveInVivoFullResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchIviveInVivoByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for multiple Chemical Insights identifiers. Human data are used by default when available.
    /// </remarks>
    public Task<IReadOnlyList<IviveInVivoFullResponse>> ExposureBatchSearchIviveInVivoByCichemId(ExposureBatchSearchIviveInVivoByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/ivive/invivo/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<IviveInVivoFullResponse>>(),
            ExposureBatchSearchIviveInVivoByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search in vivo data by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IviveInVivoFullResponse"/> of <see cref="ExposureBatchSearchIviveInVivoByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for multiple Chemical Insights identifiers. Human data are used by default when available.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<IviveInVivoFullResponse>, ExposureBatchSearchIviveInVivoByCichemIdError>> ExposureBatchSearchIviveInVivoByCichemIdAsResult(ExposureBatchSearchIviveInVivoByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/ivive/invivo/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<IviveInVivoFullResponse>>(),
            ExposureBatchSearchIviveInVivoByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List in vivo records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IviveInVivoListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListIviveInVivoError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full in vivo records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<IviveInVivoListResponse> ExposureListIviveInVivo(ExposureListIviveInVivoRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/ivive/invivo"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IviveInVivoListResponse>(),
            ExposureListIviveInVivoError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List in vivo records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IviveInVivoListResponse"/> of <see cref="ExposureListIviveInVivoError"/> instance.</returns>
    /// <remarks>
    /// Returns full in vivo records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<IviveInVivoListResponse, ExposureListIviveInVivoError>> ExposureListIviveInVivoAsResult(ExposureListIviveInVivoRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/ivive/invivo"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IviveInVivoListResponse>(),
            ExposureListIviveInVivoError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search in vivo data by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IviveInVivoFullResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchIviveInVivoByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for a specific Chemical Insights identifier. Human data are used by default when available.
    /// </remarks>
    public Task<IReadOnlyList<IviveInVivoFullResponse>> ExposureSearchIviveInVivoByCichemId(ExposureSearchIviveInVivoByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/ivive/invivo/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<IviveInVivoFullResponse>>(),
            ExposureSearchIviveInVivoByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search in vivo data by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IviveInVivoFullResponse"/> of <see cref="ExposureSearchIviveInVivoByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for a specific Chemical Insights identifier. Human data are used by default when available.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<IviveInVivoFullResponse>, ExposureSearchIviveInVivoByCichemIdError>> ExposureSearchIviveInVivoByCichemIdAsResult(ExposureSearchIviveInVivoByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/ivive/invivo/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<IviveInVivoFullResponse>>(),
            ExposureSearchIviveInVivoByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
