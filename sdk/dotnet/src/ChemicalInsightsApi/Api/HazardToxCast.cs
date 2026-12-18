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
using ChemicalInsightsApi.Requests.HazardToxCast;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// ToxCast androgen receptor (AR) and estrogen receptor (ER) pathway models.
/// </summary>
public sealed class HazardToxCast
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal HazardToxCast(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch search ToxCast AR pathway models by CIChem IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ToxcastArPathwayModelProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardBatchSearchToxcastArPathwayModelByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns ToxCast androgen receptor pathway model predictions for multiple CIChem identifiers.
    /// Supports optional 'projection' query parameter.
    /// Allowed projection values: detail (default), cipher-toxcast-ar.
    /// Maximum batch size is 1000.
    /// </remarks>
    public Task<IReadOnlyList<ToxcastArPathwayModelProjectionResponse>> HazardBatchSearchToxcastArPathwayModelByCichemId(HazardBatchSearchToxcastArPathwayModelByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/toxcast/ar/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<ToxcastArPathwayModelProjectionResponse>>(),
            HazardBatchSearchToxcastArPathwayModelByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search ToxCast AR pathway models by CIChem IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ToxcastArPathwayModelProjectionResponse"/> of <see cref="HazardBatchSearchToxcastArPathwayModelByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns ToxCast androgen receptor pathway model predictions for multiple CIChem identifiers.
    /// Supports optional 'projection' query parameter.
    /// Allowed projection values: detail (default), cipher-toxcast-ar.
    /// Maximum batch size is 1000.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<ToxcastArPathwayModelProjectionResponse>, HazardBatchSearchToxcastArPathwayModelByCichemIdError>> HazardBatchSearchToxcastArPathwayModelByCichemIdAsResult(HazardBatchSearchToxcastArPathwayModelByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/toxcast/ar/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<ToxcastArPathwayModelProjectionResponse>>(),
            HazardBatchSearchToxcastArPathwayModelByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search ToxCast ER pathway models by CIChem IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ToxcastErPathwayModelProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardBatchSearchToxcastErPathwayModelByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns ToxCast estrogen receptor pathway model predictions for multiple CIChem identifiers. Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-er. Maximum batch size is 1000.
    /// </remarks>
    public Task<IReadOnlyList<ToxcastErPathwayModelProjectionResponse>> HazardBatchSearchToxcastErPathwayModelByCichemId(HazardBatchSearchToxcastErPathwayModelByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/toxcast/er/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<ToxcastErPathwayModelProjectionResponse>>(),
            HazardBatchSearchToxcastErPathwayModelByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search ToxCast ER pathway models by CIChem IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ToxcastErPathwayModelProjectionResponse"/> of <see cref="HazardBatchSearchToxcastErPathwayModelByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns ToxCast estrogen receptor pathway model predictions for multiple CIChem identifiers. Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-er. Maximum batch size is 1000.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<ToxcastErPathwayModelProjectionResponse>, HazardBatchSearchToxcastErPathwayModelByCichemIdError>> HazardBatchSearchToxcastErPathwayModelByCichemIdAsResult(HazardBatchSearchToxcastErPathwayModelByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/toxcast/er/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<ToxcastErPathwayModelProjectionResponse>>(),
            HazardBatchSearchToxcastErPathwayModelByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List ToxcastArPathwayModel records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ToxcastArPathwayModelListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListToxcastArPathwayModelError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ToxcastArPathwayModelListResponse> HazardListToxcastArPathwayModel(HazardListToxcastArPathwayModelRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/toxcast/ar"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ToxcastArPathwayModelListResponse>(),
            HazardListToxcastArPathwayModelError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List ToxcastArPathwayModel records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ToxcastArPathwayModelListResponse"/> of <see cref="HazardListToxcastArPathwayModelError"/> instance.</returns>
    /// <remarks>
    /// Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<ToxcastArPathwayModelListResponse, HazardListToxcastArPathwayModelError>> HazardListToxcastArPathwayModelAsResult(HazardListToxcastArPathwayModelRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/toxcast/ar"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ToxcastArPathwayModelListResponse>(),
            HazardListToxcastArPathwayModelError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List ToxcastErPathwayModel records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ToxcastErPathwayModelListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListToxcastErPathwayModelError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ToxcastErPathwayModelListResponse> HazardListToxcastErPathwayModel(HazardListToxcastErPathwayModelRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/toxcast/er"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ToxcastErPathwayModelListResponse>(),
            HazardListToxcastErPathwayModelError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List ToxcastErPathwayModel records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ToxcastErPathwayModelListResponse"/> of <see cref="HazardListToxcastErPathwayModelError"/> instance.</returns>
    /// <remarks>
    /// Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<ToxcastErPathwayModelListResponse, HazardListToxcastErPathwayModelError>> HazardListToxcastErPathwayModelAsResult(HazardListToxcastErPathwayModelRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/toxcast/er"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ToxcastErPathwayModelListResponse>(),
            HazardListToxcastErPathwayModelError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find ToxCast AR pathway models by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ToxcastArPathwayModelProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchToxcastArPathwayModelByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all ToxCast androgen receptor pathway model predictions for the specified CIChem identifier.
    /// Supports optional 'projection' query parameter to control response shape:
    /// - detail (default): all fields including confidence intervals, cytotoxicity, and pseudo AC metrics
    /// - cipher-toxcast-ar: flattened agonist and antagonist model results
    /// Returns an empty list if no results are found.
    /// </remarks>
    public Task<IReadOnlyList<ToxcastArPathwayModelProjectionResponse>> HazardSearchToxcastArPathwayModelByCichemId(HazardSearchToxcastArPathwayModelByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/toxcast/ar/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<ToxcastArPathwayModelProjectionResponse>>(),
            HazardSearchToxcastArPathwayModelByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find ToxCast AR pathway models by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ToxcastArPathwayModelProjectionResponse"/> of <see cref="HazardSearchToxcastArPathwayModelByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns all ToxCast androgen receptor pathway model predictions for the specified CIChem identifier.
    /// Supports optional 'projection' query parameter to control response shape:
    /// - detail (default): all fields including confidence intervals, cytotoxicity, and pseudo AC metrics
    /// - cipher-toxcast-ar: flattened agonist and antagonist model results
    /// Returns an empty list if no results are found.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<ToxcastArPathwayModelProjectionResponse>, HazardSearchToxcastArPathwayModelByCichemIdError>> HazardSearchToxcastArPathwayModelByCichemIdAsResult(HazardSearchToxcastArPathwayModelByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/toxcast/ar/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<ToxcastArPathwayModelProjectionResponse>>(),
            HazardSearchToxcastArPathwayModelByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find ToxCast ER pathway models by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ToxcastErPathwayModelProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchToxcastErPathwayModelByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all ToxCast estrogen receptor pathway model predictions for the specified CIChem identifier.
    /// Supports optional 'projection' query parameter to control response shape:
    /// - detail (default): all fields including threshold values and references
    /// - cipher-toxcast-er: fields for the Navigator UI
    /// Returns an empty list if no results are found.
    /// </remarks>
    public Task<IReadOnlyList<ToxcastErPathwayModelProjectionResponse>> HazardSearchToxcastErPathwayModelByCichemId(HazardSearchToxcastErPathwayModelByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/models/toxcast/er/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<ToxcastErPathwayModelProjectionResponse>>(),
            HazardSearchToxcastErPathwayModelByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find ToxCast ER pathway models by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ToxcastErPathwayModelProjectionResponse"/> of <see cref="HazardSearchToxcastErPathwayModelByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns all ToxCast estrogen receptor pathway model predictions for the specified CIChem identifier.
    /// Supports optional 'projection' query parameter to control response shape:
    /// - detail (default): all fields including threshold values and references
    /// - cipher-toxcast-er: fields for the Navigator UI
    /// Returns an empty list if no results are found.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<ToxcastErPathwayModelProjectionResponse>, HazardSearchToxcastErPathwayModelByCichemIdError>> HazardSearchToxcastErPathwayModelByCichemIdAsResult(HazardSearchToxcastErPathwayModelByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/models/toxcast/er/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<ToxcastErPathwayModelProjectionResponse>>(),
            HazardSearchToxcastErPathwayModelByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
