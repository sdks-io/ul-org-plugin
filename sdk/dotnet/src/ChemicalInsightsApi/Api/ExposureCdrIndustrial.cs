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
using ChemicalInsightsApi.Requests.ExposureCdrIndustrial;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// EPA CDR industrial use data and summaries.
/// </summary>
public sealed class ExposureCdrIndustrial
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ExposureCdrIndustrial(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch search CDR industrial data by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrIndustrialDataFullSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchCdrIndustrialDataByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns CDR industrial data records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<CdrIndustrialDataFullSearchResponse> ExposureBatchSearchCdrIndustrialDataByCichemId(ExposureBatchSearchCdrIndustrialDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/industrial/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<CdrIndustrialDataFullSearchResponse>(),
            ExposureBatchSearchCdrIndustrialDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search CDR industrial data by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrIndustrialDataFullSearchResponse"/> of <see cref="ExposureBatchSearchCdrIndustrialDataByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns CDR industrial data records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<ApiResult<CdrIndustrialDataFullSearchResponse, ExposureBatchSearchCdrIndustrialDataByCichemIdError>> ExposureBatchSearchCdrIndustrialDataByCichemIdAsResult(ExposureBatchSearchCdrIndustrialDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/industrial/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<CdrIndustrialDataFullSearchResponse>(),
            ExposureBatchSearchCdrIndustrialDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search CDR industrial summary by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrIndustrialSummaryFullSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchCdrIndustrialSummaryByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns CDR industrial summary records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<CdrIndustrialSummaryFullSearchResponse> ExposureBatchSearchCdrIndustrialSummaryByCichemId(ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/industrial/summary/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<CdrIndustrialSummaryFullSearchResponse>(),
            ExposureBatchSearchCdrIndustrialSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search CDR industrial summary by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrIndustrialSummaryFullSearchResponse"/> of <see cref="ExposureBatchSearchCdrIndustrialSummaryByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns CDR industrial summary records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<ApiResult<CdrIndustrialSummaryFullSearchResponse, ExposureBatchSearchCdrIndustrialSummaryByCichemIdError>> ExposureBatchSearchCdrIndustrialSummaryByCichemIdAsResult(ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/industrial/summary/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<CdrIndustrialSummaryFullSearchResponse>(),
            ExposureBatchSearchCdrIndustrialSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List CDR industrial data records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrIndustrialDataListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListCdrIndustrialDataError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full CDR industrial data records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<CdrIndustrialDataListResponse> ExposureListCdrIndustrialData(ExposureListCdrIndustrialDataRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/industrial"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrIndustrialDataListResponse>(),
            ExposureListCdrIndustrialDataError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List CDR industrial data records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrIndustrialDataListResponse"/> of <see cref="ExposureListCdrIndustrialDataError"/> instance.</returns>
    /// <remarks>
    /// Returns full CDR industrial data records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<CdrIndustrialDataListResponse, ExposureListCdrIndustrialDataError>> ExposureListCdrIndustrialDataAsResult(ExposureListCdrIndustrialDataRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/industrial"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrIndustrialDataListResponse>(),
            ExposureListCdrIndustrialDataError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List CDR industrial summary records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrIndustrialSummaryListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListCdrIndustrialSummaryError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full CDR industrial summary records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<CdrIndustrialSummaryListResponse> ExposureListCdrIndustrialSummary(ExposureListCdrIndustrialSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/industrial/summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrIndustrialSummaryListResponse>(),
            ExposureListCdrIndustrialSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List CDR industrial summary records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrIndustrialSummaryListResponse"/> of <see cref="ExposureListCdrIndustrialSummaryError"/> instance.</returns>
    /// <remarks>
    /// Returns full CDR industrial summary records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<CdrIndustrialSummaryListResponse, ExposureListCdrIndustrialSummaryError>> ExposureListCdrIndustrialSummaryAsResult(ExposureListCdrIndustrialSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/industrial/summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrIndustrialSummaryListResponse>(),
            ExposureListCdrIndustrialSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search CDR industrial data by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrIndustrialDataResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchCdrIndustrialDataByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns CDR industrial use data for a given Chemical Insights Registry of Chemicals Identifier.
    /// </remarks>
    public Task<CdrIndustrialDataResponse> ExposureSearchCdrIndustrialDataByCichemId(ExposureSearchCdrIndustrialDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/industrial/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrIndustrialDataResponse>(),
            ExposureSearchCdrIndustrialDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search CDR industrial data by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrIndustrialDataResponse"/> of <see cref="ExposureSearchCdrIndustrialDataByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns CDR industrial use data for a given Chemical Insights Registry of Chemicals Identifier.
    /// </remarks>
    public Task<ApiResult<CdrIndustrialDataResponse, ExposureSearchCdrIndustrialDataByCichemIdError>> ExposureSearchCdrIndustrialDataByCichemIdAsResult(ExposureSearchCdrIndustrialDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/industrial/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrIndustrialDataResponse>(),
            ExposureSearchCdrIndustrialDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search CDR industrial summary by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CdrIndustrialSummaryResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchCdrIndustrialSummaryByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns summary of industrial use NAICS categories for a given Chemical Insights Registry of Chemicals Identifier.
    /// </remarks>
    public Task<CdrIndustrialSummaryResponse> ExposureSearchCdrIndustrialSummaryByCichemId(ExposureSearchCdrIndustrialSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/cdr/industrial/summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrIndustrialSummaryResponse>(),
            ExposureSearchCdrIndustrialSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search CDR industrial summary by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CdrIndustrialSummaryResponse"/> of <see cref="ExposureSearchCdrIndustrialSummaryByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns summary of industrial use NAICS categories for a given Chemical Insights Registry of Chemicals Identifier.
    /// </remarks>
    public Task<ApiResult<CdrIndustrialSummaryResponse, ExposureSearchCdrIndustrialSummaryByCichemIdError>> ExposureSearchCdrIndustrialSummaryByCichemIdAsResult(ExposureSearchCdrIndustrialSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/cdr/industrial/summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CdrIndustrialSummaryResponse>(),
            ExposureSearchCdrIndustrialSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
