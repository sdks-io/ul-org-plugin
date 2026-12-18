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
using ChemicalInsightsApi.Requests.ExposureUseDefinitions;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Definitions for function categories, list presence keywords and product use categories (PUC).
/// </summary>
public sealed class ExposureUseDefinitions
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ExposureUseDefinitions(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// List function category definitions
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="FunctionCategoryDefinitionListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListFunctionCategoryDefinitionError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns function category definition records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<FunctionCategoryDefinitionListResponse> ExposureListFunctionCategoryDefinition(ExposureListFunctionCategoryDefinitionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/functional/category-definitions"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<FunctionCategoryDefinitionListResponse>(),
            ExposureListFunctionCategoryDefinitionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List function category definitions
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="FunctionCategoryDefinitionListResponse"/> of <see cref="ExposureListFunctionCategoryDefinitionError"/> instance.</returns>
    /// <remarks>
    /// Returns function category definition records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<FunctionCategoryDefinitionListResponse, ExposureListFunctionCategoryDefinitionError>> ExposureListFunctionCategoryDefinitionAsResult(ExposureListFunctionCategoryDefinitionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/functional/category-definitions"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<FunctionCategoryDefinitionListResponse>(),
            ExposureListFunctionCategoryDefinitionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List list presence keyword definitions
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ListPresenceKeywordDefinitionListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListListPresenceKeywordDefinitionError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns list presence keyword definitions records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ListPresenceKeywordDefinitionListResponse> ExposureListListPresenceKeywordDefinition(ExposureListListPresenceKeywordDefinitionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/list-presence/keyword-definitions"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ListPresenceKeywordDefinitionListResponse>(),
            ExposureListListPresenceKeywordDefinitionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List list presence keyword definitions
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ListPresenceKeywordDefinitionListResponse"/> of <see cref="ExposureListListPresenceKeywordDefinitionError"/> instance.</returns>
    /// <remarks>
    /// Returns list presence keyword definitions records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<ListPresenceKeywordDefinitionListResponse, ExposureListListPresenceKeywordDefinitionError>> ExposureListListPresenceKeywordDefinitionAsResult(ExposureListListPresenceKeywordDefinitionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/list-presence/keyword-definitions"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ListPresenceKeywordDefinitionListResponse>(),
            ExposureListListPresenceKeywordDefinitionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List PUC definitions
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="PucDefinitionListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListPucDefinitionError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns PUC definitions records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<PucDefinitionListResponse> ExposureListPucDefinition(ExposureListPucDefinitionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/puc-definitions"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<PucDefinitionListResponse>(),
            ExposureListPucDefinitionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List PUC definitions
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="PucDefinitionListResponse"/> of <see cref="ExposureListPucDefinitionError"/> instance.</returns>
    /// <remarks>
    /// Returns PUC definitions records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<PucDefinitionListResponse, ExposureListPucDefinitionError>> ExposureListPucDefinitionAsResult(ExposureListPucDefinitionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/puc-definitions"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<PucDefinitionListResponse>(),
            ExposureListPucDefinitionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search function category definitions by function category
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="FunctionCategoryDefinitionDetailSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns function category definition records for a given function category value.
    /// </remarks>
    public Task<FunctionCategoryDefinitionDetailSearchResponse> ExposureSearchFunctionCategoryDefinitionByFunctionCategory(ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default(
                "/exposure/use/functional/category-definitions/search/by-function-category/{functionCategory}"),
            [new TemplateParam("functionCategory", request.FunctionCategory)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<FunctionCategoryDefinitionDetailSearchResponse>(),
            ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search function category definitions by function category
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="FunctionCategoryDefinitionDetailSearchResponse"/> of <see cref="ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError"/> instance.</returns>
    /// <remarks>
    /// Returns function category definition records for a given function category value.
    /// </remarks>
    public Task<ApiResult<FunctionCategoryDefinitionDetailSearchResponse, ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError>> ExposureSearchFunctionCategoryDefinitionByFunctionCategoryAsResult(ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default(
                "/exposure/use/functional/category-definitions/search/by-function-category/{functionCategory}"),
            [new TemplateParam("functionCategory", request.FunctionCategory)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<FunctionCategoryDefinitionDetailSearchResponse>(),
            ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search list presence keyword definitions by keyword
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ListPresenceKeywordDefinitionDetailSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchListPresenceKeywordDefinitionByKeywordError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns list presence keyword definition records for a given list presence keyword value (exact match).
    /// </remarks>
    public Task<ListPresenceKeywordDefinitionDetailSearchResponse> ExposureSearchListPresenceKeywordDefinitionByKeyword(ExposureSearchListPresenceKeywordDefinitionByKeywordRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/list-presence/keyword-definitions/search/by-keyword/{keyword}"),
            [new TemplateParam("keyword", request.Keyword)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ListPresenceKeywordDefinitionDetailSearchResponse>(),
            ExposureSearchListPresenceKeywordDefinitionByKeywordError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search list presence keyword definitions by keyword
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ListPresenceKeywordDefinitionDetailSearchResponse"/> of <see cref="ExposureSearchListPresenceKeywordDefinitionByKeywordError"/> instance.</returns>
    /// <remarks>
    /// Returns list presence keyword definition records for a given list presence keyword value (exact match).
    /// </remarks>
    public Task<ApiResult<ListPresenceKeywordDefinitionDetailSearchResponse, ExposureSearchListPresenceKeywordDefinitionByKeywordError>> ExposureSearchListPresenceKeywordDefinitionByKeywordAsResult(ExposureSearchListPresenceKeywordDefinitionByKeywordRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/list-presence/keyword-definitions/search/by-keyword/{keyword}"),
            [new TemplateParam("keyword", request.Keyword)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ListPresenceKeywordDefinitionDetailSearchResponse>(),
            ExposureSearchListPresenceKeywordDefinitionByKeywordError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search PUC definitions by short name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="PucDefinitionDetailSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchPucDefinitionByPucShortError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns PUC definition records for a given PUC short name value (exact match, uses index).
    /// </remarks>
    public Task<PucDefinitionDetailSearchResponse> ExposureSearchPucDefinitionByPucShort(ExposureSearchPucDefinitionByPucShortRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/puc-definitions/search/by-puc-short/{pucShort}"),
            [new TemplateParam("pucShort", request.PucShort)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<PucDefinitionDetailSearchResponse>(),
            ExposureSearchPucDefinitionByPucShortError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search PUC definitions by short name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="PucDefinitionDetailSearchResponse"/> of <see cref="ExposureSearchPucDefinitionByPucShortError"/> instance.</returns>
    /// <remarks>
    /// Returns PUC definition records for a given PUC short name value (exact match, uses index).
    /// </remarks>
    public Task<ApiResult<PucDefinitionDetailSearchResponse, ExposureSearchPucDefinitionByPucShortError>> ExposureSearchPucDefinitionByPucShortAsResult(ExposureSearchPucDefinitionByPucShortRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/puc-definitions/search/by-puc-short/{pucShort}"),
            [new TemplateParam("pucShort", request.PucShort)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<PucDefinitionDetailSearchResponse>(),
            ExposureSearchPucDefinitionByPucShortError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
