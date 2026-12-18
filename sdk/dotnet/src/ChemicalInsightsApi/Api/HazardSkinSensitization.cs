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
using ChemicalInsightsApi.Requests.HazardSkinSensitization;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Skin sensitization data.
/// </summary>
public sealed class HazardSkinSensitization
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal HazardSkinSensitization(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch search skin sensitization by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="SkinSensitizationSummarySearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardBatchSearchSkinSensitizationByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all skin sensitization records for a batch of Chemical Insights Unique Chemical IDs. Results have no guaranteed order.
    /// </remarks>
    public Task<SkinSensitizationSummarySearchResponse> HazardBatchSearchSkinSensitizationByCichemId(HazardBatchSearchSkinSensitizationByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/skin-sensitization/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<SkinSensitizationSummarySearchResponse>(),
            HazardBatchSearchSkinSensitizationByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search skin sensitization by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="SkinSensitizationSummarySearchResponse"/> of <see cref="HazardBatchSearchSkinSensitizationByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns all skin sensitization records for a batch of Chemical Insights Unique Chemical IDs. Results have no guaranteed order.
    /// </remarks>
    public Task<ApiResult<SkinSensitizationSummarySearchResponse, HazardBatchSearchSkinSensitizationByCichemIdError>> HazardBatchSearchSkinSensitizationByCichemIdAsResult(HazardBatchSearchSkinSensitizationByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/skin-sensitization/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<SkinSensitizationSummarySearchResponse>(),
            HazardBatchSearchSkinSensitizationByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List skin sensitization records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="SkinSensitizationListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListSkinSensitizationError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns skin sensitization records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<SkinSensitizationListResponse> HazardListSkinSensitization(HazardListSkinSensitizationRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/skin-sensitization"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<SkinSensitizationListResponse>(),
            HazardListSkinSensitizationError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List skin sensitization records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="SkinSensitizationListResponse"/> of <see cref="HazardListSkinSensitizationError"/> instance.</returns>
    /// <remarks>
    /// Returns skin sensitization records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<SkinSensitizationListResponse, HazardListSkinSensitizationError>> HazardListSkinSensitizationAsResult(HazardListSkinSensitizationRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/skin-sensitization"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<SkinSensitizationListResponse>(),
            HazardListSkinSensitizationError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search skin sensitization by indexed query parameters
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="SkinSensitizationSummarySearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchSkinSensitizationError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all skin sensitization records filtered by cichem_id. Results have no guaranteed order.
    /// </remarks>
    public Task<SkinSensitizationSummarySearchResponse> HazardSearchSkinSensitization(HazardSearchSkinSensitizationRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/skin-sensitization/search"),
            [],
            [new Param("cichemId", request.CichemId)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<SkinSensitizationSummarySearchResponse>(),
            HazardSearchSkinSensitizationError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search skin sensitization by indexed query parameters
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="SkinSensitizationSummarySearchResponse"/> of <see cref="HazardSearchSkinSensitizationError"/> instance.</returns>
    /// <remarks>
    /// Returns all skin sensitization records filtered by cichem_id. Results have no guaranteed order.
    /// </remarks>
    public Task<ApiResult<SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationError>> HazardSearchSkinSensitizationAsResult(HazardSearchSkinSensitizationRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/skin-sensitization/search"),
            [],
            [new Param("cichemId", request.CichemId)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<SkinSensitizationSummarySearchResponse>(),
            HazardSearchSkinSensitizationError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search skin sensitization by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="SkinSensitizationSummarySearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchSkinSensitizationByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all skin sensitization records for one Chemical Insights Unique Chemical ID. Results have no guaranteed order. Empty matches return data=[].
    /// </remarks>
    public Task<SkinSensitizationSummarySearchResponse> HazardSearchSkinSensitizationByCichemId(HazardSearchSkinSensitizationByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/skin-sensitization/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<SkinSensitizationSummarySearchResponse>(),
            HazardSearchSkinSensitizationByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search skin sensitization by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="SkinSensitizationSummarySearchResponse"/> of <see cref="HazardSearchSkinSensitizationByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns all skin sensitization records for one Chemical Insights Unique Chemical ID. Results have no guaranteed order. Empty matches return data=[].
    /// </remarks>
    public Task<ApiResult<SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationByCichemIdError>> HazardSearchSkinSensitizationByCichemIdAsResult(HazardSearchSkinSensitizationByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/skin-sensitization/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<SkinSensitizationSummarySearchResponse>(),
            HazardSearchSkinSensitizationByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
