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
using ChemicalInsightsApi.Requests.HazardAssayBioactivity;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Targeted assay bioactivity, summaries and minimum bioactivity.
/// </summary>
public sealed class HazardAssayBioactivity
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal HazardAssayBioactivity(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// List Bioactivity records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="BioactivityListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListBioactivityError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<BioactivityListResponse> HazardListBioactivity(HazardListBioactivityRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivityListResponse>(),
            HazardListBioactivityError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Bioactivity records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="BioactivityListResponse"/> of <see cref="HazardListBioactivityError"/> instance.</returns>
    /// <remarks>
    /// Returns full Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<BioactivityListResponse, HazardListBioactivityError>> HazardListBioactivityAsResult(HazardListBioactivityRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivityListResponse>(),
            HazardListBioactivityError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Bioactivity By Assay List records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="BioactivityAssayListListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListBioactivityAssayListError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Bioactivity By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<BioactivityAssayListListResponse> HazardListBioactivityAssayList(HazardListBioactivityAssayListRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/assay-list"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivityAssayListListResponse>(),
            HazardListBioactivityAssayListError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Bioactivity By Assay List records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="BioactivityAssayListListResponse"/> of <see cref="HazardListBioactivityAssayListError"/> instance.</returns>
    /// <remarks>
    /// Returns full Bioactivity By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<BioactivityAssayListListResponse, HazardListBioactivityAssayListError>> HazardListBioactivityAssayListAsResult(HazardListBioactivityAssayListRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/assay-list"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivityAssayListListResponse>(),
            HazardListBioactivityAssayListError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Bioactivity Summary records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="BioactivitySummaryListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListBioactivitySummaryError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<BioactivitySummaryListResponse> HazardListBioactivitySummary(HazardListBioactivitySummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivitySummaryListResponse>(),
            HazardListBioactivitySummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Bioactivity Summary records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="BioactivitySummaryListResponse"/> of <see cref="HazardListBioactivitySummaryError"/> instance.</returns>
    /// <remarks>
    /// Returns full Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<BioactivitySummaryListResponse, HazardListBioactivitySummaryError>> HazardListBioactivitySummaryAsResult(HazardListBioactivitySummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivitySummaryListResponse>(),
            HazardListBioactivitySummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Bioactivity Summary By Assay List records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="BioactivitySummaryAssayListListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListBioactivitySummaryAssayListError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<BioactivitySummaryAssayListListResponse> HazardListBioactivitySummaryAssayList(HazardListBioactivitySummaryAssayListRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/summary/assay-list"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivitySummaryAssayListListResponse>(),
            HazardListBioactivitySummaryAssayListError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Bioactivity Summary By Assay List records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="BioactivitySummaryAssayListListResponse"/> of <see cref="HazardListBioactivitySummaryAssayListError"/> instance.</returns>
    /// <remarks>
    /// Returns full Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<BioactivitySummaryAssayListListResponse, HazardListBioactivitySummaryAssayListError>> HazardListBioactivitySummaryAssayListAsResult(HazardListBioactivitySummaryAssayListRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/summary/assay-list"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivitySummaryAssayListListResponse>(),
            HazardListBioactivitySummaryAssayListError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Minimum Bioactivity records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="MinimumBioactivityListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListMinimumBioactivityError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Minimum Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<MinimumBioactivityListResponse> HazardListMinimumBioactivity(HazardListMinimumBioactivityRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/minimum"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<MinimumBioactivityListResponse>(),
            HazardListMinimumBioactivityError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Minimum Bioactivity records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="MinimumBioactivityListResponse"/> of <see cref="HazardListMinimumBioactivityError"/> instance.</returns>
    /// <remarks>
    /// Returns full Minimum Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<MinimumBioactivityListResponse, HazardListMinimumBioactivityError>> HazardListMinimumBioactivityAsResult(HazardListMinimumBioactivityRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/minimum"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<MinimumBioactivityListResponse>(),
            HazardListMinimumBioactivityError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search bioactivity-by-assay-list by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="BioactivityAssayListProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchBioactivityAssayListByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns bioactivity-by-assay-list records for the given CIChem checksum chemical identifier. Use the 'projection' parameter to select 'detail' (default, all columns), 'cipher-potency-assay-list' (compact AC50/cytotoxicity potency by assay list, representative high-confidence active hits only), or 'cipher-potency-tissue' (same, grouped by tissue).
    /// </remarks>
    public Task<BioactivityAssayListProjectionResponse> HazardSearchBioactivityAssayListByCichemId(HazardSearchBioactivityAssayListByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/assay-list/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivityAssayListProjectionResponse>(),
            HazardSearchBioactivityAssayListByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search bioactivity-by-assay-list by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="BioactivityAssayListProjectionResponse"/> of <see cref="HazardSearchBioactivityAssayListByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns bioactivity-by-assay-list records for the given CIChem checksum chemical identifier. Use the 'projection' parameter to select 'detail' (default, all columns), 'cipher-potency-assay-list' (compact AC50/cytotoxicity potency by assay list, representative high-confidence active hits only), or 'cipher-potency-tissue' (same, grouped by tissue).
    /// </remarks>
    public Task<ApiResult<BioactivityAssayListProjectionResponse, HazardSearchBioactivityAssayListByCichemIdError>> HazardSearchBioactivityAssayListByCichemIdAsResult(HazardSearchBioactivityAssayListByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/assay-list/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivityAssayListProjectionResponse>(),
            HazardSearchBioactivityAssayListByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search bioactivity by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="BioactivitySearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchBioactivityByAeidError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns bioactivity records for the given invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<BioactivitySearchResponse> HazardSearchBioactivityByAeid(HazardSearchBioactivityByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivitySearchResponse>(),
            HazardSearchBioactivityByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search bioactivity by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="BioactivitySearchResponse"/> of <see cref="HazardSearchBioactivityByAeidError"/> instance.</returns>
    /// <remarks>
    /// Returns bioactivity records for the given invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<ApiResult<BioactivitySearchResponse, HazardSearchBioactivityByAeidError>> HazardSearchBioactivityByAeidAsResult(HazardSearchBioactivityByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivitySearchResponse>(),
            HazardSearchBioactivityByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search bioactivity by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="BioactivityProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchBioactivityByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns bioactivity records for the given CIChem checksum chemical identifier. Use the 'projection' parameter to select 'detail' (default, all columns) or 'cipher-potency-details' (compact potency/cytotoxicity/assay-annotation view).
    /// </remarks>
    public Task<BioactivityProjectionResponse> HazardSearchBioactivityByCichemId(HazardSearchBioactivityByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivityProjectionResponse>(),
            HazardSearchBioactivityByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search bioactivity by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="BioactivityProjectionResponse"/> of <see cref="HazardSearchBioactivityByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns bioactivity records for the given CIChem checksum chemical identifier. Use the 'projection' parameter to select 'detail' (default, all columns) or 'cipher-potency-details' (compact potency/cytotoxicity/assay-annotation view).
    /// </remarks>
    public Task<ApiResult<BioactivityProjectionResponse, HazardSearchBioactivityByCichemIdError>> HazardSearchBioactivityByCichemIdAsResult(HazardSearchBioactivityByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivityProjectionResponse>(),
            HazardSearchBioactivityByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search bioactivity-summary-by-assay-list by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="BioactivitySummaryAssayListProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchBioactivitySummaryAssayListByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns bioactivity-summary-by-assay-list records for the given CIChem checksum chemical identifier. Supports the <c>cipher-lst-cov-histo</c> (assay-list screening coverage) and <c>cipher-lst-active-histo</c> (assay-list active endpoint counts) projections.
    /// </remarks>
    public Task<BioactivitySummaryAssayListProjectionResponse> HazardSearchBioactivitySummaryAssayListByCichemId(HazardSearchBioactivitySummaryAssayListByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivitySummaryAssayListProjectionResponse>(),
            HazardSearchBioactivitySummaryAssayListByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search bioactivity-summary-by-assay-list by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="BioactivitySummaryAssayListProjectionResponse"/> of <see cref="HazardSearchBioactivitySummaryAssayListByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns bioactivity-summary-by-assay-list records for the given CIChem checksum chemical identifier. Supports the <c>cipher-lst-cov-histo</c> (assay-list screening coverage) and <c>cipher-lst-active-histo</c> (assay-list active endpoint counts) projections.
    /// </remarks>
    public Task<ApiResult<BioactivitySummaryAssayListProjectionResponse, HazardSearchBioactivitySummaryAssayListByCichemIdError>> HazardSearchBioactivitySummaryAssayListByCichemIdAsResult(HazardSearchBioactivitySummaryAssayListByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivitySummaryAssayListProjectionResponse>(),
            HazardSearchBioactivitySummaryAssayListByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search bioactivity summary by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="BioactivitySummaryProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchBioactivitySummaryByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns bioactivity summary records for the given CIChem checksum chemical identifier. Supports 'detail' (default, all columns), 'cipher-ta-exec-sum' (compact executive summary), and 'cipher-assay-summary' (chemistry-enriched summary for the Cipher UI) projections.
    /// </remarks>
    public Task<BioactivitySummaryProjectionResponse> HazardSearchBioactivitySummaryByCichemId(HazardSearchBioactivitySummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivitySummaryProjectionResponse>(),
            HazardSearchBioactivitySummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search bioactivity summary by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="BioactivitySummaryProjectionResponse"/> of <see cref="HazardSearchBioactivitySummaryByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns bioactivity summary records for the given CIChem checksum chemical identifier. Supports 'detail' (default, all columns), 'cipher-ta-exec-sum' (compact executive summary), and 'cipher-assay-summary' (chemistry-enriched summary for the Cipher UI) projections.
    /// </remarks>
    public Task<ApiResult<BioactivitySummaryProjectionResponse, HazardSearchBioactivitySummaryByCichemIdError>> HazardSearchBioactivitySummaryByCichemIdAsResult(HazardSearchBioactivitySummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<BioactivitySummaryProjectionResponse>(),
            HazardSearchBioactivitySummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search minimum bioactivity by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="MinimumBioactivitySearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchMinimumBioactivityByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns minimum bioactivity records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<MinimumBioactivitySearchResponse> HazardSearchMinimumBioactivityByCichemId(HazardSearchMinimumBioactivityByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/bioactivity/minimum/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<MinimumBioactivitySearchResponse>(),
            HazardSearchMinimumBioactivityByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search minimum bioactivity by CIChem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="MinimumBioactivitySearchResponse"/> of <see cref="HazardSearchMinimumBioactivityByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns minimum bioactivity records for the given CIChem checksum chemical identifier.
    /// </remarks>
    public Task<ApiResult<MinimumBioactivitySearchResponse, HazardSearchMinimumBioactivityByCichemIdError>> HazardSearchMinimumBioactivityByCichemIdAsResult(HazardSearchMinimumBioactivityByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/bioactivity/minimum/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<MinimumBioactivitySearchResponse>(),
            HazardSearchMinimumBioactivityByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
