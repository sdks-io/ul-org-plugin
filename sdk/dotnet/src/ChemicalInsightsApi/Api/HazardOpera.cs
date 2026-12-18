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
using ChemicalInsightsApi.Models.OneOf;
using ChemicalInsightsApi.Requests.HazardOpera;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// OPERA CatMOS and CERAPP/CoMPARA model endpoint predictions.
/// </summary>
public sealed class HazardOpera
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal HazardOpera(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch find OPERA CatMOS endpoint predictions by cichem_id list
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="OperaCatmosEndpointProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardBatchSearchOperaCatmosEndpointByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all OPERA CatMOS endpoint prediction records for the provided list of cichem_id values.
    /// Supports optional 'projection' query parameter.
    /// Allowed projection values: detail (default), cipher-catmos.
    /// Returns an empty list when no records match (not an error).
    /// </remarks>
    public Task<IReadOnlyList<OperaCatmosEndpointProjectionResponse>> HazardBatchSearchOperaCatmosEndpointByCichemId(HazardBatchSearchOperaCatmosEndpointByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/catmos/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<OperaCatmosEndpointProjectionResponse>>(),
            HazardBatchSearchOperaCatmosEndpointByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch find OPERA CatMOS endpoint predictions by cichem_id list
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="OperaCatmosEndpointProjectionResponse"/> of <see cref="HazardBatchSearchOperaCatmosEndpointByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns all OPERA CatMOS endpoint prediction records for the provided list of cichem_id values.
    /// Supports optional 'projection' query parameter.
    /// Allowed projection values: detail (default), cipher-catmos.
    /// Returns an empty list when no records match (not an error).
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<OperaCatmosEndpointProjectionResponse>, HazardBatchSearchOperaCatmosEndpointByCichemIdError>> HazardBatchSearchOperaCatmosEndpointByCichemIdAsResult(HazardBatchSearchOperaCatmosEndpointByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/catmos/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<OperaCatmosEndpointProjectionResponse>>(),
            HazardBatchSearchOperaCatmosEndpointByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id list
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="OperaCerappComparaEndpointProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardBatchSearchOperaCerappComparaEndpointByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the provided list of cichem_id values.
    /// Supports optional 'projection' query parameter.
    /// Allowed projection values: detail (default), cipher-compara.
    /// Returns an empty list when no records match (not an error).
    /// </remarks>
    public Task<IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>> HazardBatchSearchOperaCerappComparaEndpointByCichemId(HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/compara/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>>(),
            HazardBatchSearchOperaCerappComparaEndpointByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id list
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="OperaCerappComparaEndpointProjectionResponse"/> of <see cref="HazardBatchSearchOperaCerappComparaEndpointByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the provided list of cichem_id values.
    /// Supports optional 'projection' query parameter.
    /// Allowed projection values: detail (default), cipher-compara.
    /// Returns an empty list when no records match (not an error).
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>, HazardBatchSearchOperaCerappComparaEndpointByCichemIdError>> HazardBatchSearchOperaCerappComparaEndpointByCichemIdAsResult(HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/compara/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>>(),
            HazardBatchSearchOperaCerappComparaEndpointByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List OperaCatmosEndpoint records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="OperaCatmosEndpointListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListOperaCatmosEndpointError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<OperaCatmosEndpointListResponse> HazardListOperaCatmosEndpoint(HazardListOperaCatmosEndpointRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/catmos"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<OperaCatmosEndpointListResponse>(),
            HazardListOperaCatmosEndpointError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List OperaCatmosEndpoint records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="OperaCatmosEndpointListResponse"/> of <see cref="HazardListOperaCatmosEndpointError"/> instance.</returns>
    /// <remarks>
    /// Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<OperaCatmosEndpointListResponse, HazardListOperaCatmosEndpointError>> HazardListOperaCatmosEndpointAsResult(HazardListOperaCatmosEndpointRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/catmos"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<OperaCatmosEndpointListResponse>(),
            HazardListOperaCatmosEndpointError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List OperaCerappComparaEndpoint records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="OperaCerappComparaEndpointListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListOperaCerappComparaEndpointError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<OperaCerappComparaEndpointListResponse> HazardListOperaCerappComparaEndpoint(HazardListOperaCerappComparaEndpointRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/compara"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<OperaCerappComparaEndpointListResponse>(),
            HazardListOperaCerappComparaEndpointError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List OperaCerappComparaEndpoint records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="OperaCerappComparaEndpointListResponse"/> of <see cref="HazardListOperaCerappComparaEndpointError"/> instance.</returns>
    /// <remarks>
    /// Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<OperaCerappComparaEndpointListResponse, HazardListOperaCerappComparaEndpointError>> HazardListOperaCerappComparaEndpointAsResult(HazardListOperaCerappComparaEndpointRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/compara"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<OperaCerappComparaEndpointListResponse>(),
            HazardListOperaCerappComparaEndpointError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find OPERA CatMOS endpoint predictions by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="OperaCatmosEndpointProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchOperaCatmosEndpointByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all OPERA CatMOS endpoint prediction records for the given cichem_id.
    /// Supports optional 'projection' query parameter to control response shape:
    /// - detail (default): all fields including neighbor arrays
    /// - cipher-catmos: optimized fields for Navigator UI (includes neighbor arrays)
    /// Returns an empty list when no records are found (not an error).
    /// </remarks>
    public Task<IReadOnlyList<OperaCatmosEndpointProjectionResponse>> HazardSearchOperaCatmosEndpointByCichemId(HazardSearchOperaCatmosEndpointByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/catmos/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<OperaCatmosEndpointProjectionResponse>>(),
            HazardSearchOperaCatmosEndpointByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find OPERA CatMOS endpoint predictions by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="OperaCatmosEndpointProjectionResponse"/> of <see cref="HazardSearchOperaCatmosEndpointByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns all OPERA CatMOS endpoint prediction records for the given cichem_id.
    /// Supports optional 'projection' query parameter to control response shape:
    /// - detail (default): all fields including neighbor arrays
    /// - cipher-catmos: optimized fields for Navigator UI (includes neighbor arrays)
    /// Returns an empty list when no records are found (not an error).
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<OperaCatmosEndpointProjectionResponse>, HazardSearchOperaCatmosEndpointByCichemIdError>> HazardSearchOperaCatmosEndpointByCichemIdAsResult(HazardSearchOperaCatmosEndpointByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/catmos/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<OperaCatmosEndpointProjectionResponse>>(),
            HazardSearchOperaCatmosEndpointByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="OperaCerappComparaEndpointProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchOperaCerappComparaEndpointByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the given cichem_id.
    /// Supports optional 'projection' query parameter to control response shape:
    /// - detail (default): all fields including neighbor arrays
    /// - cipher-compara: optimized fields for Navigator UI (includes neighbor arrays)
    /// Returns an empty list when no records are found (not an error).
    /// </remarks>
    public Task<IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>> HazardSearchOperaCerappComparaEndpointByCichemId(HazardSearchOperaCerappComparaEndpointByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/compara/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>>(),
            HazardSearchOperaCerappComparaEndpointByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="OperaCerappComparaEndpointProjectionResponse"/> of <see cref="HazardSearchOperaCerappComparaEndpointByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the given cichem_id.
    /// Supports optional 'projection' query parameter to control response shape:
    /// - detail (default): all fields including neighbor arrays
    /// - cipher-compara: optimized fields for Navigator UI (includes neighbor arrays)
    /// Returns an empty list when no records are found (not an error).
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>, HazardSearchOperaCerappComparaEndpointByCichemIdError>> HazardSearchOperaCerappComparaEndpointByCichemIdAsResult(HazardSearchOperaCerappComparaEndpointByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/compara/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>>(),
            HazardSearchOperaCerappComparaEndpointByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
