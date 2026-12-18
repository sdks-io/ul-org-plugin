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
using ChemicalInsightsApi.Requests.HazardAssayAnnotation;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Targeted assay annotations and assay lists.
/// </summary>
public sealed class HazardAssayAnnotation
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal HazardAssayAnnotation(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// List Assay Annotation records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssayAnnotationListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListAssayAnnotationError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Assay Annotation records ordered by id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<AssayAnnotationListResponse> HazardListAssayAnnotation(HazardListAssayAnnotationRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/assay-annotation"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationListResponse>(),
            HazardListAssayAnnotationError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Assay Annotation records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssayAnnotationListResponse"/> of <see cref="HazardListAssayAnnotationError"/> instance.</returns>
    /// <remarks>
    /// Returns full Assay Annotation records ordered by id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<AssayAnnotationListResponse, HazardListAssayAnnotationError>> HazardListAssayAnnotationAsResult(HazardListAssayAnnotationRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/assay-annotation"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationListResponse>(),
            HazardListAssayAnnotationError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Assay Lists records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssayListListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListAssayListError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full Assay Lists records ordered by id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<AssayListListResponse> HazardListAssayList(HazardListAssayListRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/assay-lists"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayListListResponse>(),
            HazardListAssayListError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List Assay Lists records
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssayListListResponse"/> of <see cref="HazardListAssayListError"/> instance.</returns>
    /// <remarks>
    /// Returns full Assay Lists records ordered by id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.
    /// </remarks>
    public Task<ApiResult<AssayListListResponse, HazardListAssayListError>> HazardListAssayListAsResult(HazardListAssayListRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/assay-lists"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayListListResponse>(),
            HazardListAssayListError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay annotations by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssayAnnotationSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchAssayAnnotationByAeidError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns assay annotation records for an invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<AssayAnnotationSearchResponse> HazardSearchAssayAnnotationByAeid(HazardSearchAssayAnnotationByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/assay-annotation/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationSearchResponse>(),
            HazardSearchAssayAnnotationByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay annotations by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssayAnnotationSearchResponse"/> of <see cref="HazardSearchAssayAnnotationByAeidError"/> instance.</returns>
    /// <remarks>
    /// Returns assay annotation records for an invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<ApiResult<AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAeidError>> HazardSearchAssayAnnotationByAeidAsResult(HazardSearchAssayAnnotationByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/assay-annotation/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationSearchResponse>(),
            HazardSearchAssayAnnotationByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay annotations by assay name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssayAnnotationSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchAssayAnnotationByAssayNameError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns assay annotation records matching a human-readable assay name (case-insensitive).
    /// </remarks>
    public Task<AssayAnnotationSearchResponse> HazardSearchAssayAnnotationByAssayName(HazardSearchAssayAnnotationByAssayNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/assay-annotation/search/by-assay-name/{assayName}"),
            [new TemplateParam("assayName", request.AssayName)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationSearchResponse>(),
            HazardSearchAssayAnnotationByAssayNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay annotations by assay name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssayAnnotationSearchResponse"/> of <see cref="HazardSearchAssayAnnotationByAssayNameError"/> instance.</returns>
    /// <remarks>
    /// Returns assay annotation records matching a human-readable assay name (case-insensitive).
    /// </remarks>
    public Task<ApiResult<AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAssayNameError>> HazardSearchAssayAnnotationByAssayNameAsResult(HazardSearchAssayAnnotationByAssayNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/assay-annotation/search/by-assay-name/{assayName}"),
            [new TemplateParam("assayName", request.AssayName)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationSearchResponse>(),
            HazardSearchAssayAnnotationByAssayNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay annotations by NCBI taxon id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssayAnnotationSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchAssayAnnotationByNcbiTaxonIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns assay annotation records for a NCBI taxonomy id of the assay organism.
    /// </remarks>
    public Task<AssayAnnotationSearchResponse> HazardSearchAssayAnnotationByNcbiTaxonId(HazardSearchAssayAnnotationByNcbiTaxonIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/assay-annotation/search/by-ncbi-taxon-id/{ncbiTaxonId}"),
            [new TemplateParam("ncbiTaxonId", request.NcbiTaxonId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationSearchResponse>(),
            HazardSearchAssayAnnotationByNcbiTaxonIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay annotations by NCBI taxon id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssayAnnotationSearchResponse"/> of <see cref="HazardSearchAssayAnnotationByNcbiTaxonIdError"/> instance.</returns>
    /// <remarks>
    /// Returns assay annotation records for a NCBI taxonomy id of the assay organism.
    /// </remarks>
    public Task<ApiResult<AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByNcbiTaxonIdError>> HazardSearchAssayAnnotationByNcbiTaxonIdAsResult(HazardSearchAssayAnnotationByNcbiTaxonIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/assay-annotation/search/by-ncbi-taxon-id/{ncbiTaxonId}"),
            [new TemplateParam("ncbiTaxonId", request.NcbiTaxonId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationSearchResponse>(),
            HazardSearchAssayAnnotationByNcbiTaxonIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay annotations by official gene symbol
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssayAnnotationSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchAssayAnnotationByOfficialSymbolError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns assay annotation records whose semicolon-delimited official gene symbol list contains the given symbol (case-insensitive, partial match).
    /// </remarks>
    public Task<AssayAnnotationSearchResponse> HazardSearchAssayAnnotationByOfficialSymbol(HazardSearchAssayAnnotationByOfficialSymbolRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/assay-annotation/search/by-official-symbol/{symbol}"),
            [new TemplateParam("symbol", request.Symbol)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationSearchResponse>(),
            HazardSearchAssayAnnotationByOfficialSymbolError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay annotations by official gene symbol
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssayAnnotationSearchResponse"/> of <see cref="HazardSearchAssayAnnotationByOfficialSymbolError"/> instance.</returns>
    /// <remarks>
    /// Returns assay annotation records whose semicolon-delimited official gene symbol list contains the given symbol (case-insensitive, partial match).
    /// </remarks>
    public Task<ApiResult<AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByOfficialSymbolError>> HazardSearchAssayAnnotationByOfficialSymbolAsResult(HazardSearchAssayAnnotationByOfficialSymbolRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/assay-annotation/search/by-official-symbol/{symbol}"),
            [new TemplateParam("symbol", request.Symbol)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationSearchResponse>(),
            HazardSearchAssayAnnotationByOfficialSymbolError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay annotations by tissue
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssayAnnotationSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchAssayAnnotationByTissueError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns assay annotation records matching a tissue of origin (case-insensitive).
    /// </remarks>
    public Task<AssayAnnotationSearchResponse> HazardSearchAssayAnnotationByTissue(HazardSearchAssayAnnotationByTissueRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/assay-annotation/search/by-tissue/{tissue}"),
            [new TemplateParam("tissue", request.Tissue)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationSearchResponse>(),
            HazardSearchAssayAnnotationByTissueError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay annotations by tissue
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssayAnnotationSearchResponse"/> of <see cref="HazardSearchAssayAnnotationByTissueError"/> instance.</returns>
    /// <remarks>
    /// Returns assay annotation records matching a tissue of origin (case-insensitive).
    /// </remarks>
    public Task<ApiResult<AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByTissueError>> HazardSearchAssayAnnotationByTissueAsResult(HazardSearchAssayAnnotationByTissueRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/assay-annotation/search/by-tissue/{tissue}"),
            [new TemplateParam("tissue", request.Tissue)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayAnnotationSearchResponse>(),
            HazardSearchAssayAnnotationByTissueError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay lists by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssayListSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchAssayListByAeidError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns assay list records containing an invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<AssayListSearchResponse> HazardSearchAssayListByAeid(HazardSearchAssayListByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/assay-lists/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayListSearchResponse>(),
            HazardSearchAssayListByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay lists by aeid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssayListSearchResponse"/> of <see cref="HazardSearchAssayListByAeidError"/> instance.</returns>
    /// <remarks>
    /// Returns assay list records containing an invitrodb assay endpoint id (aeid).
    /// </remarks>
    public Task<ApiResult<AssayListSearchResponse, HazardSearchAssayListByAeidError>> HazardSearchAssayListByAeidAsResult(HazardSearchAssayListByAeidRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/assay-lists/search/by-aeid/{aeid}"),
            [new TemplateParam("aeid", request.Aeid)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayListSearchResponse>(),
            HazardSearchAssayListByAeidError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay lists by name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssayListSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchAssayListByNameError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns assay list records matching an assay collection (list) name (case-insensitive).
    /// </remarks>
    public Task<AssayListSearchResponse> HazardSearchAssayListByName(HazardSearchAssayListByNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/targeted-assays/assay-lists/search/by-name/{name}"),
            [new TemplateParam("name", request.Name)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayListSearchResponse>(),
            HazardSearchAssayListByNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assay lists by name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssayListSearchResponse"/> of <see cref="HazardSearchAssayListByNameError"/> instance.</returns>
    /// <remarks>
    /// Returns assay list records matching an assay collection (list) name (case-insensitive).
    /// </remarks>
    public Task<ApiResult<AssayListSearchResponse, HazardSearchAssayListByNameError>> HazardSearchAssayListByNameAsResult(HazardSearchAssayListByNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/targeted-assays/assay-lists/search/by-name/{name}"),
            [new TemplateParam("name", request.Name)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssayListSearchResponse>(),
            HazardSearchAssayListByNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
