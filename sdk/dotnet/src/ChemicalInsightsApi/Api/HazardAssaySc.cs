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
using ChemicalInsightsApi.Requests.HazardAssaySc;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Targeted assay single-concentration (SC) data, summaries and representative samples.
/// </summary>
public sealed class HazardAssaySc
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal HazardAssaySc(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// List Sc All Data records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScAllDataListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListScAllDataError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Sc All Data records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ScAllDataListResponse> HazardListScAllData(HazardListScAllDataRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/sc"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScAllDataListResponse>(),
            HazardListScAllDataError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Sc All Data records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScAllDataListResponse"/> of <see cref="HazardListScAllDataError"/> instance.</returns>
    /// <remarks>
    /// Returns full Sc All Data records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<ScAllDataListResponse, HazardListScAllDataError>> HazardListScAllDataAsResult(HazardListScAllDataRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/sc"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScAllDataListResponse>(),
            HazardListScAllDataError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Sc Representative Sample records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScRepresentativeSampleListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListScRepresentativeSampleError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Sc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ScRepresentativeSampleListResponse> HazardListScRepresentativeSample(HazardListScRepresentativeSampleRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/representative"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScRepresentativeSampleListResponse>(),
            HazardListScRepresentativeSampleError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Sc Representative Sample records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScRepresentativeSampleListResponse"/> of <see cref="HazardListScRepresentativeSampleError"/> instance.</returns>
    /// <remarks>
    /// Returns full Sc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<ScRepresentativeSampleListResponse, HazardListScRepresentativeSampleError>> HazardListScRepresentativeSampleAsResult(HazardListScRepresentativeSampleRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/representative"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScRepresentativeSampleListResponse>(),
            HazardListScRepresentativeSampleError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Sc Bioactivity Summary records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScSummaryListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListScSummaryError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Sc Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ScSummaryListResponse> HazardListScSummary(HazardListScSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummaryListResponse>(),
            HazardListScSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Sc Bioactivity Summary records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScSummaryListResponse"/> of <see cref="HazardListScSummaryError"/> instance.</returns>
    /// <remarks>
    /// Returns full Sc Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<ScSummaryListResponse, HazardListScSummaryError>> HazardListScSummaryAsResult(HazardListScSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummaryListResponse>(),
            HazardListScSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Sc Bioactivity Summary By Assay List records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScSummaryAssayListListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListScSummaryAssayListError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Sc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ScSummaryAssayListListResponse> HazardListScSummaryAssayList(HazardListScSummaryAssayListRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/summary/assay-list"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummaryAssayListListResponse>(),
            HazardListScSummaryAssayListError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Sc Bioactivity Summary By Assay List records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScSummaryAssayListListResponse"/> of <see cref="HazardListScSummaryAssayListError"/> instance.</returns>
    /// <remarks>
    /// Returns full Sc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<ScSummaryAssayListListResponse, HazardListScSummaryAssayListError>> HazardListScSummaryAssayListAsResult(HazardListScSummaryAssayListRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/summary/assay-list"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummaryAssayListListResponse>(),
            HazardListScSummaryAssayListError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc all data by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScAllDataSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchScAllDataByAeidError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns sc all data records for the given invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<ScAllDataSearchResponse> HazardSearchScAllDataByAeid(HazardSearchScAllDataByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScAllDataSearchResponse>(),
            HazardSearchScAllDataByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc all data by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScAllDataSearchResponse"/> of <see cref="HazardSearchScAllDataByAeidError"/> instance.</returns>
    /// <remarks>
    /// Returns sc all data records for the given invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<ApiResult<ScAllDataSearchResponse, HazardSearchScAllDataByAeidError>> HazardSearchScAllDataByAeidAsResult(HazardSearchScAllDataByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScAllDataSearchResponse>(),
            HazardSearchScAllDataByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc all data by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScAllDataSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchScAllDataByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns sc all data records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<ScAllDataSearchResponse> HazardSearchScAllDataByCichemId(HazardSearchScAllDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScAllDataSearchResponse>(),
            HazardSearchScAllDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc all data by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScAllDataSearchResponse"/> of <see cref="HazardSearchScAllDataByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns sc all data records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<ApiResult<ScAllDataSearchResponse, HazardSearchScAllDataByCichemIdError>> HazardSearchScAllDataByCichemIdAsResult(HazardSearchScAllDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScAllDataSearchResponse>(),
            HazardSearchScAllDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc representative sample by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScRepresentativeSampleSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchScRepresentativeSampleByAeidError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns sc representative sample records for the given invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<ScRepresentativeSampleSearchResponse> HazardSearchScRepresentativeSampleByAeid(HazardSearchScRepresentativeSampleByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/representative/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScRepresentativeSampleSearchResponse>(),
            HazardSearchScRepresentativeSampleByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc representative sample by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScRepresentativeSampleSearchResponse"/> of <see cref="HazardSearchScRepresentativeSampleByAeidError"/> instance.</returns>
    /// <remarks>
    /// Returns sc representative sample records for the given invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<ApiResult<ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByAeidError>> HazardSearchScRepresentativeSampleByAeidAsResult(HazardSearchScRepresentativeSampleByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/representative/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScRepresentativeSampleSearchResponse>(),
            HazardSearchScRepresentativeSampleByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc representative sample by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScRepresentativeSampleSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchScRepresentativeSampleByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns sc representative sample records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<ScRepresentativeSampleSearchResponse> HazardSearchScRepresentativeSampleByCichemId(HazardSearchScRepresentativeSampleByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/representative/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScRepresentativeSampleSearchResponse>(),
            HazardSearchScRepresentativeSampleByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc representative sample by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScRepresentativeSampleSearchResponse"/> of <see cref="HazardSearchScRepresentativeSampleByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns sc representative sample records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<ApiResult<ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByCichemIdError>> HazardSearchScRepresentativeSampleByCichemIdAsResult(HazardSearchScRepresentativeSampleByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/representative/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScRepresentativeSampleSearchResponse>(),
            HazardSearchScRepresentativeSampleByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc bioactivity summary by assay list by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScSummaryAssayListSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchScSummaryAssayListByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns sc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact match).
    /// </remarks>
    public Task<ScSummaryAssayListSearchResponse> HazardSearchScSummaryAssayListByCichemId(HazardSearchScSummaryAssayListByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummaryAssayListSearchResponse>(),
            HazardSearchScSummaryAssayListByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc bioactivity summary by assay list by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScSummaryAssayListSearchResponse"/> of <see cref="HazardSearchScSummaryAssayListByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns sc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact match).
    /// </remarks>
    public Task<ApiResult<ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByCichemIdError>> HazardSearchScSummaryAssayListByCichemIdAsResult(HazardSearchScSummaryAssayListByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummaryAssayListSearchResponse>(),
            HazardSearchScSummaryAssayListByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc bioactivity summary by assay list by assay list id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScSummaryAssayListSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchScSummaryAssayListByIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns sc bioactivity summary by assay list records for the given invitrodb assay list (collection) id (exact match).
    /// </remarks>
    public Task<ScSummaryAssayListSearchResponse> HazardSearchScSummaryAssayListById(HazardSearchScSummaryAssayListByIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default(
                "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-id/{assayListId}"),
            [new TemplateParam("assayListId", request.AssayListId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummaryAssayListSearchResponse>(),
            HazardSearchScSummaryAssayListByIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc bioactivity summary by assay list by assay list id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScSummaryAssayListSearchResponse"/> of <see cref="HazardSearchScSummaryAssayListByIdError"/> instance.</returns>
    /// <remarks>
    /// Returns sc bioactivity summary by assay list records for the given invitrodb assay list (collection) id (exact match).
    /// </remarks>
    public Task<ApiResult<ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByIdError>> HazardSearchScSummaryAssayListByIdAsResult(HazardSearchScSummaryAssayListByIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default(
                "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-id/{assayListId}"),
            [new TemplateParam("assayListId", request.AssayListId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummaryAssayListSearchResponse>(),
            HazardSearchScSummaryAssayListByIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc bioactivity summary by assay list by assay list name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScSummaryAssayListSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchScSummaryAssayListByNameError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns sc bioactivity summary by assay list records whose assay collection (list) name contains the given value, using a case-insensitive partial match (ILIKE).
    /// </remarks>
    public Task<ScSummaryAssayListSearchResponse> HazardSearchScSummaryAssayListByName(HazardSearchScSummaryAssayListByNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default(
                "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-name/{assayListName}"),
            [new TemplateParam("assayListName", request.AssayListName)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummaryAssayListSearchResponse>(),
            HazardSearchScSummaryAssayListByNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc bioactivity summary by assay list by assay list name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScSummaryAssayListSearchResponse"/> of <see cref="HazardSearchScSummaryAssayListByNameError"/> instance.</returns>
    /// <remarks>
    /// Returns sc bioactivity summary by assay list records whose assay collection (list) name contains the given value, using a case-insensitive partial match (ILIKE).
    /// </remarks>
    public Task<ApiResult<ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByNameError>> HazardSearchScSummaryAssayListByNameAsResult(HazardSearchScSummaryAssayListByNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default(
                "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-name/{assayListName}"),
            [new TemplateParam("assayListName", request.AssayListName)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummaryAssayListSearchResponse>(),
            HazardSearchScSummaryAssayListByNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc bioactivity summary by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ScSummarySearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchScSummaryByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns sc bioactivity summary records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<ScSummarySearchResponse> HazardSearchScSummaryByCichemId(HazardSearchScSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummarySearchResponse>(),
            HazardSearchScSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sc bioactivity summary by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ScSummarySearchResponse"/> of <see cref="HazardSearchScSummaryByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns sc bioactivity summary records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<ApiResult<ScSummarySearchResponse, HazardSearchScSummaryByCichemIdError>> HazardSearchScSummaryByCichemIdAsResult(HazardSearchScSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/sc/summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ScSummarySearchResponse>(),
            HazardSearchScSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
