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
using ChemicalInsightsApi.Requests.ExposureFunctionalUse;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Collected and predicted functional use data.
/// </summary>
public sealed class ExposureFunctionalUse
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ExposureFunctionalUse(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch search collected functional use data by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="FunctionalUseFullSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchCollectedFunctionalUseByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns collected functional use data records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<FunctionalUseFullSearchResponse> ExposureBatchSearchCollectedFunctionalUseByCichemId(ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/functional/collected/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<FunctionalUseFullSearchResponse>(),
            ExposureBatchSearchCollectedFunctionalUseByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search collected functional use data by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="FunctionalUseFullSearchResponse"/> of <see cref="ExposureBatchSearchCollectedFunctionalUseByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns collected functional use data records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<ApiResult<FunctionalUseFullSearchResponse, ExposureBatchSearchCollectedFunctionalUseByCichemIdError>> ExposureBatchSearchCollectedFunctionalUseByCichemIdAsResult(ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/functional/collected/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<FunctionalUseFullSearchResponse>(),
            ExposureBatchSearchCollectedFunctionalUseByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search predicted functional use by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="PredictedFunctionalUseFullSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchPredictedFunctionalUseByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns predicted functional use for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<PredictedFunctionalUseFullSearchResponse> ExposureBatchSearchPredictedFunctionalUseByCichemId(ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/functional/predicted/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<PredictedFunctionalUseFullSearchResponse>(),
            ExposureBatchSearchPredictedFunctionalUseByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search predicted functional use by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="PredictedFunctionalUseFullSearchResponse"/> of <see cref="ExposureBatchSearchPredictedFunctionalUseByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns predicted functional use for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<ApiResult<PredictedFunctionalUseFullSearchResponse, ExposureBatchSearchPredictedFunctionalUseByCichemIdError>> ExposureBatchSearchPredictedFunctionalUseByCichemIdAsResult(ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/functional/predicted/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<PredictedFunctionalUseFullSearchResponse>(),
            ExposureBatchSearchPredictedFunctionalUseByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List collected functional use records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="FunctionalUseListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListCollectedFunctionalUseError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full collected functional use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<FunctionalUseListResponse> ExposureListCollectedFunctionalUse(ExposureListCollectedFunctionalUseRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/functional/collected"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<FunctionalUseListResponse>(),
            ExposureListCollectedFunctionalUseError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List collected functional use records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="FunctionalUseListResponse"/> of <see cref="ExposureListCollectedFunctionalUseError"/> instance.</returns>
    /// <remarks>
    /// Returns full collected functional use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<FunctionalUseListResponse, ExposureListCollectedFunctionalUseError>> ExposureListCollectedFunctionalUseAsResult(ExposureListCollectedFunctionalUseRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/functional/collected"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<FunctionalUseListResponse>(),
            ExposureListCollectedFunctionalUseError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List predicted functional use records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="PredictedFunctionalUseListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListPredictedFunctionalUseError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full predicted functional use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<PredictedFunctionalUseListResponse> ExposureListPredictedFunctionalUse(ExposureListPredictedFunctionalUseRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/functional/predicted"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<PredictedFunctionalUseListResponse>(),
            ExposureListPredictedFunctionalUseError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List predicted functional use records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="PredictedFunctionalUseListResponse"/> of <see cref="ExposureListPredictedFunctionalUseError"/> instance.</returns>
    /// <remarks>
    /// Returns full predicted functional use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<PredictedFunctionalUseListResponse, ExposureListPredictedFunctionalUseError>> ExposureListPredictedFunctionalUseAsResult(ExposureListPredictedFunctionalUseRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/functional/predicted"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<PredictedFunctionalUseListResponse>(),
            ExposureListPredictedFunctionalUseError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collected functional use data by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="FunctionalUseResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchCollectedFunctionalUseByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns collected functional use data for a given Chemical Insights Chemical Identifier.
    /// </remarks>
    public Task<FunctionalUseResponse> ExposureSearchCollectedFunctionalUseByCichemId(ExposureSearchCollectedFunctionalUseByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/functional/collected/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<FunctionalUseResponse>(),
            ExposureSearchCollectedFunctionalUseByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collected functional use data by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="FunctionalUseResponse"/> of <see cref="ExposureSearchCollectedFunctionalUseByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns collected functional use data for a given Chemical Insights Chemical Identifier.
    /// </remarks>
    public Task<ApiResult<FunctionalUseResponse, ExposureSearchCollectedFunctionalUseByCichemIdError>> ExposureSearchCollectedFunctionalUseByCichemIdAsResult(ExposureSearchCollectedFunctionalUseByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/functional/collected/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<FunctionalUseResponse>(),
            ExposureSearchCollectedFunctionalUseByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search predicted functional use data by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="PredictedFunctionalUseResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchPredictedFunctionalUseByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns predicted functional use data for a given Chemical Insights Chemical Identifier.
    /// </remarks>
    public Task<PredictedFunctionalUseResponse> ExposureSearchPredictedFunctionalUseByCichemId(ExposureSearchPredictedFunctionalUseByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/functional/predicted/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<PredictedFunctionalUseResponse>(),
            ExposureSearchPredictedFunctionalUseByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search predicted functional use data by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="PredictedFunctionalUseResponse"/> of <see cref="ExposureSearchPredictedFunctionalUseByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns predicted functional use data for a given Chemical Insights Chemical Identifier.
    /// </remarks>
    public Task<ApiResult<PredictedFunctionalUseResponse, ExposureSearchPredictedFunctionalUseByCichemIdError>> ExposureSearchPredictedFunctionalUseByCichemIdAsResult(ExposureSearchPredictedFunctionalUseByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/functional/predicted/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<PredictedFunctionalUseResponse>(),
            ExposureSearchPredictedFunctionalUseByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
