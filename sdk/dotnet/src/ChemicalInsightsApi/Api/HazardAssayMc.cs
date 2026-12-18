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
using ChemicalInsightsApi.Requests.HazardAssayMc;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Targeted assay multi-concentration (MC) data, summaries and representative samples.
/// </summary>
public sealed class HazardAssayMc
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal HazardAssayMc(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// List Mc All Data records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McAllDataListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListMcAllDataError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Mc All Data records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<McAllDataListResponse> HazardListMcAllData(HazardListMcAllDataRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/mc"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McAllDataListResponse>(),
            HazardListMcAllDataError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Mc All Data records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McAllDataListResponse"/> of <see cref="HazardListMcAllDataError"/> instance.</returns>
    /// <remarks>
    /// Returns full Mc All Data records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<McAllDataListResponse, HazardListMcAllDataError>> HazardListMcAllDataAsResult(HazardListMcAllDataRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/mc"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McAllDataListResponse>(),
            HazardListMcAllDataError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Mc Representative Sample records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McRepresentativeSampleListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListMcRepresentativeSampleError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Mc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<McRepresentativeSampleListResponse> HazardListMcRepresentativeSample(HazardListMcRepresentativeSampleRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/representative"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McRepresentativeSampleListResponse>(),
            HazardListMcRepresentativeSampleError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Mc Representative Sample records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McRepresentativeSampleListResponse"/> of <see cref="HazardListMcRepresentativeSampleError"/> instance.</returns>
    /// <remarks>
    /// Returns full Mc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<McRepresentativeSampleListResponse, HazardListMcRepresentativeSampleError>> HazardListMcRepresentativeSampleAsResult(HazardListMcRepresentativeSampleRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/representative"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McRepresentativeSampleListResponse>(),
            HazardListMcRepresentativeSampleError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List mc bioactivity summary records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McSummaryProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListMcSummaryError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Without a projection parameter, returns full mc bioactivity summary records ordered by cichem_id and id, using keyset pagination (limit, nextCursor); total is the page size and traversal is not a snapshot. When a projection parameter is supplied, returns all records without pagination using <c>cipher-mc-sum-med-ac50</c> (cichem/DTXSID, median AC50, log10 median AC50). page, size and sort are not supported.
    /// </remarks>
    public Task<McSummaryProjectionResponse> HazardListMcSummary(HazardListMcSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/summary"),
            [],
            [
                new Param("projection", request.Projection),
                new Param("limit", request.Limit),
                new Param("nextCursor", request.NextCursor),
            ],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummaryProjectionResponse>(),
            HazardListMcSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List mc bioactivity summary records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McSummaryProjectionResponse"/> of <see cref="HazardListMcSummaryError"/> instance.</returns>
    /// <remarks>
    /// Without a projection parameter, returns full mc bioactivity summary records ordered by cichem_id and id, using keyset pagination (limit, nextCursor); total is the page size and traversal is not a snapshot. When a projection parameter is supplied, returns all records without pagination using <c>cipher-mc-sum-med-ac50</c> (cichem/DTXSID, median AC50, log10 median AC50). page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<McSummaryProjectionResponse, HazardListMcSummaryError>> HazardListMcSummaryAsResult(HazardListMcSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/summary"),
            [],
            [
                new Param("projection", request.Projection),
                new Param("limit", request.Limit),
                new Param("nextCursor", request.NextCursor),
            ],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummaryProjectionResponse>(),
            HazardListMcSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Mc Bioactivity Summary By Assay List records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McSummaryAssayListListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListMcSummaryAssayListError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Mc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<McSummaryAssayListListResponse> HazardListMcSummaryAssayList(HazardListMcSummaryAssayListRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/summary/assay-list"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummaryAssayListListResponse>(),
            HazardListMcSummaryAssayListError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Mc Bioactivity Summary By Assay List records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McSummaryAssayListListResponse"/> of <see cref="HazardListMcSummaryAssayListError"/> instance.</returns>
    /// <remarks>
    /// Returns full Mc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<McSummaryAssayListListResponse, HazardListMcSummaryAssayListError>> HazardListMcSummaryAssayListAsResult(HazardListMcSummaryAssayListRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/summary/assay-list"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummaryAssayListListResponse>(),
            HazardListMcSummaryAssayListError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc all data by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McAllDataSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchMcAllDataByAeidError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns mc all data records for the given invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<McAllDataSearchResponse> HazardSearchMcAllDataByAeid(HazardSearchMcAllDataByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McAllDataSearchResponse>(),
            HazardSearchMcAllDataByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc all data by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McAllDataSearchResponse"/> of <see cref="HazardSearchMcAllDataByAeidError"/> instance.</returns>
    /// <remarks>
    /// Returns mc all data records for the given invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<ApiResult<McAllDataSearchResponse, HazardSearchMcAllDataByAeidError>> HazardSearchMcAllDataByAeidAsResult(HazardSearchMcAllDataByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McAllDataSearchResponse>(),
            HazardSearchMcAllDataByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc all data by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McAllDataSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchMcAllDataByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns mc all data records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<McAllDataSearchResponse> HazardSearchMcAllDataByCichemId(HazardSearchMcAllDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McAllDataSearchResponse>(),
            HazardSearchMcAllDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc all data by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McAllDataSearchResponse"/> of <see cref="HazardSearchMcAllDataByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns mc all data records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<ApiResult<McAllDataSearchResponse, HazardSearchMcAllDataByCichemIdError>> HazardSearchMcAllDataByCichemIdAsResult(HazardSearchMcAllDataByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McAllDataSearchResponse>(),
            HazardSearchMcAllDataByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc representative sample by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McRepresentativeSampleSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchMcRepresentativeSampleByAeidError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns mc representative sample records for the given invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<McRepresentativeSampleSearchResponse> HazardSearchMcRepresentativeSampleByAeid(HazardSearchMcRepresentativeSampleByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/representative/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McRepresentativeSampleSearchResponse>(),
            HazardSearchMcRepresentativeSampleByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc representative sample by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McRepresentativeSampleSearchResponse"/> of <see cref="HazardSearchMcRepresentativeSampleByAeidError"/> instance.</returns>
    /// <remarks>
    /// Returns mc representative sample records for the given invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<ApiResult<McRepresentativeSampleSearchResponse, HazardSearchMcRepresentativeSampleByAeidError>> HazardSearchMcRepresentativeSampleByAeidAsResult(HazardSearchMcRepresentativeSampleByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/representative/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McRepresentativeSampleSearchResponse>(),
            HazardSearchMcRepresentativeSampleByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc representative sample by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McRepresentativeSampleProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchMcRepresentativeSampleByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns mc representative sample records for the given CIChem checksum chemical identifier. Supports 'detail' (default, all columns) and 'cipher-mbc-dist-histo' (active-hit AC50 potency, compact) projections.
    /// </remarks>
    public Task<McRepresentativeSampleProjectionResponse> HazardSearchMcRepresentativeSampleByCichemId(HazardSearchMcRepresentativeSampleByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/representative/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McRepresentativeSampleProjectionResponse>(),
            HazardSearchMcRepresentativeSampleByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc representative sample by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McRepresentativeSampleProjectionResponse"/> of <see cref="HazardSearchMcRepresentativeSampleByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns mc representative sample records for the given CIChem checksum chemical identifier. Supports 'detail' (default, all columns) and 'cipher-mbc-dist-histo' (active-hit AC50 potency, compact) projections.
    /// </remarks>
    public Task<ApiResult<McRepresentativeSampleProjectionResponse, HazardSearchMcRepresentativeSampleByCichemIdError>> HazardSearchMcRepresentativeSampleByCichemIdAsResult(HazardSearchMcRepresentativeSampleByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/representative/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McRepresentativeSampleProjectionResponse>(),
            HazardSearchMcRepresentativeSampleByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc bioactivity summary by assay list by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McSummaryAssayListSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchMcSummaryAssayListByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns mc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact match).
    /// </remarks>
    public Task<McSummaryAssayListSearchResponse> HazardSearchMcSummaryAssayListByCichemId(HazardSearchMcSummaryAssayListByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummaryAssayListSearchResponse>(),
            HazardSearchMcSummaryAssayListByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc bioactivity summary by assay list by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McSummaryAssayListSearchResponse"/> of <see cref="HazardSearchMcSummaryAssayListByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns mc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact match).
    /// </remarks>
    public Task<ApiResult<McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByCichemIdError>> HazardSearchMcSummaryAssayListByCichemIdAsResult(HazardSearchMcSummaryAssayListByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummaryAssayListSearchResponse>(),
            HazardSearchMcSummaryAssayListByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc bioactivity summary by assay list by assay list id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McSummaryAssayListSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchMcSummaryAssayListByIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns mc bioactivity summary by assay list records for the given invitrodb assay list (collection) id (exact match).
    /// </remarks>
    public Task<McSummaryAssayListSearchResponse> HazardSearchMcSummaryAssayListById(HazardSearchMcSummaryAssayListByIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default(
                "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-id/{assayListId}"),
            [new TemplateParam("assayListId", request.AssayListId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummaryAssayListSearchResponse>(),
            HazardSearchMcSummaryAssayListByIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc bioactivity summary by assay list by assay list id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McSummaryAssayListSearchResponse"/> of <see cref="HazardSearchMcSummaryAssayListByIdError"/> instance.</returns>
    /// <remarks>
    /// Returns mc bioactivity summary by assay list records for the given invitrodb assay list (collection) id (exact match).
    /// </remarks>
    public Task<ApiResult<McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByIdError>> HazardSearchMcSummaryAssayListByIdAsResult(HazardSearchMcSummaryAssayListByIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default(
                "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-id/{assayListId}"),
            [new TemplateParam("assayListId", request.AssayListId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummaryAssayListSearchResponse>(),
            HazardSearchMcSummaryAssayListByIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc bioactivity summary by assay list by assay list name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McSummaryAssayListSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchMcSummaryAssayListByNameError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns mc bioactivity summary by assay list records whose assay collection (list) name contains the given value, using a case-insensitive partial match (ILIKE).
    /// </remarks>
    public Task<McSummaryAssayListSearchResponse> HazardSearchMcSummaryAssayListByName(HazardSearchMcSummaryAssayListByNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default(
                "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-name/{assayListName}"),
            [new TemplateParam("assayListName", request.AssayListName)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummaryAssayListSearchResponse>(),
            HazardSearchMcSummaryAssayListByNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc bioactivity summary by assay list by assay list name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McSummaryAssayListSearchResponse"/> of <see cref="HazardSearchMcSummaryAssayListByNameError"/> instance.</returns>
    /// <remarks>
    /// Returns mc bioactivity summary by assay list records whose assay collection (list) name contains the given value, using a case-insensitive partial match (ILIKE).
    /// </remarks>
    public Task<ApiResult<McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByNameError>> HazardSearchMcSummaryAssayListByNameAsResult(HazardSearchMcSummaryAssayListByNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default(
                "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-name/{assayListName}"),
            [new TemplateParam("assayListName", request.AssayListName)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummaryAssayListSearchResponse>(),
            HazardSearchMcSummaryAssayListByNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc bioactivity summary by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="McSummarySearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchMcSummaryByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns mc bioactivity summary records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<McSummarySearchResponse> HazardSearchMcSummaryByCichemId(HazardSearchMcSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummarySearchResponse>(),
            HazardSearchMcSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search mc bioactivity summary by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="McSummarySearchResponse"/> of <see cref="HazardSearchMcSummaryByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns mc bioactivity summary records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<ApiResult<McSummarySearchResponse, HazardSearchMcSummaryByCichemIdError>> HazardSearchMcSummaryByCichemIdAsResult(HazardSearchMcSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/mc/summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<McSummarySearchResponse>(),
            HazardSearchMcSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
