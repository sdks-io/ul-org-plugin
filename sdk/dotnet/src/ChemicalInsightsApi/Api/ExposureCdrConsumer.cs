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
using ChemicalInsightsApi.Requests.ExposureCdrConsumer;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// EPA CDR consumer and commercial use data and summaries.
/// </summary>
public sealed class ExposureCdrConsumer
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ExposureCdrConsumer(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch search CDR consumer data by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrConsumerDataFullSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchCdrConsumerDataByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns CDR consumer data records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<CdrConsumerDataFullSearchResponse> ExposureBatchSearchCdrConsumerDataByCichemId(ExposureBatchSearchCdrConsumerDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/consumer/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<CdrConsumerDataFullSearchResponse>(),
            ExposureBatchSearchCdrConsumerDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search CDR consumer data by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrConsumerDataFullSearchResponse"/> of <see cref="ExposureBatchSearchCdrConsumerDataByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns CDR consumer data records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<ApiResult<CdrConsumerDataFullSearchResponse, ExposureBatchSearchCdrConsumerDataByCichemIdError>> ExposureBatchSearchCdrConsumerDataByCichemIdAsResult(ExposureBatchSearchCdrConsumerDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/consumer/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<CdrConsumerDataFullSearchResponse>(),
            ExposureBatchSearchCdrConsumerDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search CDR consumer summary by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrConsumerSummaryFullSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchCdrConsumerSummaryByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns CDR consumer summary records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<CdrConsumerSummaryFullSearchResponse> ExposureBatchSearchCdrConsumerSummaryByCichemId(ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/consumer/summary/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<CdrConsumerSummaryFullSearchResponse>(),
            ExposureBatchSearchCdrConsumerSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search CDR consumer summary by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrConsumerSummaryFullSearchResponse"/> of <see cref="ExposureBatchSearchCdrConsumerSummaryByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns CDR consumer summary records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<ApiResult<CdrConsumerSummaryFullSearchResponse, ExposureBatchSearchCdrConsumerSummaryByCichemIdError>> ExposureBatchSearchCdrConsumerSummaryByCichemIdAsResult(ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/consumer/summary/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<CdrConsumerSummaryFullSearchResponse>(),
            ExposureBatchSearchCdrConsumerSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List CDR consumer data records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrConsumerDataListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListCdrConsumerDataError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full CDR consumer data records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<CdrConsumerDataListResponse> ExposureListCdrConsumerData(ExposureListCdrConsumerDataRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/consumer"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrConsumerDataListResponse>(),
            ExposureListCdrConsumerDataError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List CDR consumer data records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrConsumerDataListResponse"/> of <see cref="ExposureListCdrConsumerDataError"/> instance.</returns>
    /// <remarks>
    /// Returns full CDR consumer data records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<CdrConsumerDataListResponse, ExposureListCdrConsumerDataError>> ExposureListCdrConsumerDataAsResult(ExposureListCdrConsumerDataRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/consumer"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrConsumerDataListResponse>(),
            ExposureListCdrConsumerDataError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List CDR consumer summary records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrConsumerSummaryListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListCdrConsumerSummaryError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full CDR consumer summary records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<CdrConsumerSummaryListResponse> ExposureListCdrConsumerSummary(ExposureListCdrConsumerSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/consumer/summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrConsumerSummaryListResponse>(),
            ExposureListCdrConsumerSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List CDR consumer summary records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrConsumerSummaryListResponse"/> of <see cref="ExposureListCdrConsumerSummaryError"/> instance.</returns>
    /// <remarks>
    /// Returns full CDR consumer summary records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<CdrConsumerSummaryListResponse, ExposureListCdrConsumerSummaryError>> ExposureListCdrConsumerSummaryAsResult(ExposureListCdrConsumerSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/consumer/summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrConsumerSummaryListResponse>(),
            ExposureListCdrConsumerSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search CDR consumer data by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrConsumerDataResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchCdrConsumerDataByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns CDR consumer and commercial use data for a given Chemical Insights Registry of Chemicals Identifier.
    /// </remarks>
    public Task<CdrConsumerDataResponse> ExposureSearchCdrConsumerDataByCichemId(ExposureSearchCdrConsumerDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/consumer/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrConsumerDataResponse>(),
            ExposureSearchCdrConsumerDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search CDR consumer data by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrConsumerDataResponse"/> of <see cref="ExposureSearchCdrConsumerDataByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns CDR consumer and commercial use data for a given Chemical Insights Registry of Chemicals Identifier.
    /// </remarks>
    public Task<ApiResult<CdrConsumerDataResponse, ExposureSearchCdrConsumerDataByCichemIdError>> ExposureSearchCdrConsumerDataByCichemIdAsResult(ExposureSearchCdrConsumerDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/consumer/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrConsumerDataResponse>(),
            ExposureSearchCdrConsumerDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search CDR consumer summary by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrConsumerSummaryResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchCdrConsumerSummaryByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns summary of commercial or consumer use categories for a given Chemical Insights Registry of Chemicals Identifier.
    /// </remarks>
    public Task<CdrConsumerSummaryResponse> ExposureSearchCdrConsumerSummaryByCichemId(ExposureSearchCdrConsumerSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/consumer/summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrConsumerSummaryResponse>(),
            ExposureSearchCdrConsumerSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search CDR consumer summary by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrConsumerSummaryResponse"/> of <see cref="ExposureSearchCdrConsumerSummaryByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns summary of commercial or consumer use categories for a given Chemical Insights Registry of Chemicals Identifier.
    /// </remarks>
    public Task<ApiResult<CdrConsumerSummaryResponse, ExposureSearchCdrConsumerSummaryByCichemIdError>> ExposureSearchCdrConsumerSummaryByCichemIdAsResult(ExposureSearchCdrConsumerSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/consumer/summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrConsumerSummaryResponse>(),
            ExposureSearchCdrConsumerSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
