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
using ChemicalInsightsApi.Requests.PlatformUiConfig;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// UI configuration used by the Navigator frontend: grid configuration, link specifications and help content.
/// </summary>
public sealed class PlatformUiConfig
{
    private readonly RawClient _rawClient;
    private readonly Server _server;

    internal PlatformUiConfig(RawClient rawClient, Server server)
    {
        _rawClient = rawClient;
        _server = server;
    }

    /// <summary>
    /// Create one or more columns for an existing grid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="GridColumnCreatedResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="CreateColumnsError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Creates column definitions in ui.ui_grid_column for the given grid. Accepts a non-empty array of column definitions. All columns are validated before any are inserted (all-or-nothing). fieldName, displayOrder, and rowGroupIndex must be unique within the submitted array and across existing columns.
    /// </remarks>
    public Task<IReadOnlyList<GridColumnCreatedResponse>> CreateColumns(CreateColumnsRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/ui-config/grid/{gridKey}/columns"),
            [new TemplateParam("gridKey", request.GridKey)],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<GridColumnCreatedResponse>>(),
            CreateColumnsError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Create one or more columns for an existing grid
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="GridColumnCreatedResponse"/> of <see cref="CreateColumnsError"/> instance.</returns>
    /// <remarks>
    /// Creates column definitions in ui.ui_grid_column for the given grid. Accepts a non-empty array of column definitions. All columns are validated before any are inserted (all-or-nothing). fieldName, displayOrder, and rowGroupIndex must be unique within the submitted array and across existing columns.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<GridColumnCreatedResponse>, CreateColumnsError>> CreateColumnsAsResult(CreateColumnsRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/ui-config/grid/{gridKey}/columns"),
            [new TemplateParam("gridKey", request.GridKey)],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<GridColumnCreatedResponse>>(),
            CreateColumnsError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Create a grid configuration
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="GridConfigResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="CreateGridError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Creates a new grid record in ui.ui_grid. Returns the created grid with an empty columns list.
    /// </remarks>
    public Task<GridConfigResponse> CreateGrid(CreateGridRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/ui-config/grid"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<GridConfigResponse>(),
            CreateGridError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Create a grid configuration
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="GridConfigResponse"/> of <see cref="CreateGridError"/> instance.</returns>
    /// <remarks>
    /// Creates a new grid record in ui.ui_grid. Returns the created grid with an empty columns list.
    /// </remarks>
    public Task<ApiResult<GridConfigResponse, CreateGridError>> CreateGridAsResult(CreateGridRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/ui-config/grid"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<GridConfigResponse>(),
            CreateGridError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get all UI help content records
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="HelpContentResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="GetAllHelpContentError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all help content records from ui.ui_help_content, ordered by lookup_key. The frontend loads this at startup and resolves tooltip or panel help by lookupKey. Returns an empty array when no records are configured.
    /// </remarks>
    public Task<IReadOnlyList<HelpContentResponse>> GetAllHelpContent(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/ui-config/help-content"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<HelpContentResponse>>(),
            GetAllHelpContentError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get all UI help content records
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="HelpContentResponse"/> of <see cref="GetAllHelpContentError"/> instance.</returns>
    /// <remarks>
    /// Returns all help content records from ui.ui_help_content, ordered by lookup_key. The frontend loads this at startup and resolves tooltip or panel help by lookupKey. Returns an empty array when no records are configured.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<HelpContentResponse>, GetAllHelpContentError>> GetAllHelpContentAsResult(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/ui-config/help-content"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<HelpContentResponse>>(),
            GetAllHelpContentError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get all active UI link specifications
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="LinkSpecResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="GetAllLinkSpecsError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all active link specifications from ui.ui_link_spec, ordered by link_key. Only rows where is_active = true are returned. The frontend loads this at startup and resolves link behavior by linkKey. Returns an empty array when no active records are configured.
    /// </remarks>
    public Task<IReadOnlyList<LinkSpecResponse>> GetAllLinkSpecs(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/ui-config/link-specs"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<LinkSpecResponse>>(),
            GetAllLinkSpecsError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get all active UI link specifications
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="LinkSpecResponse"/> of <see cref="GetAllLinkSpecsError"/> instance.</returns>
    /// <remarks>
    /// Returns all active link specifications from ui.ui_link_spec, ordered by link_key. Only rows where is_active = true are returned. The frontend loads this at startup and resolves link behavior by linkKey. Returns an empty array when no active records are configured.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<LinkSpecResponse>, GetAllLinkSpecsError>> GetAllLinkSpecsAsResult(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/ui-config/link-specs"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<LinkSpecResponse>>(),
            GetAllLinkSpecsError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get grid configuration by grid key
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="GridConfigResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="GetByGridKeyError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns the grid configuration including ordered active column definitions for the given unique grid key. Only active grids and active columns are returned. Columns are ordered by display order. When detailGridKey is set, the detail grid is loaded and included one level deep.
    /// </remarks>
    public Task<GridConfigResponse> GetByGridKey(GetByGridKeyRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/ui-config/grid/search/by-grid-key/{gridKey}"),
            [new TemplateParam("gridKey", request.GridKey)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<GridConfigResponse>(),
            GetByGridKeyError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get grid configuration by grid key
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="GridConfigResponse"/> of <see cref="GetByGridKeyError"/> instance.</returns>
    /// <remarks>
    /// Returns the grid configuration including ordered active column definitions for the given unique grid key. Only active grids and active columns are returned. Columns are ordered by display order. When detailGridKey is set, the detail grid is loaded and included one level deep.
    /// </remarks>
    public Task<ApiResult<GridConfigResponse, GetByGridKeyError>> GetByGridKeyAsResult(GetByGridKeyRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/ui-config/grid/search/by-grid-key/{gridKey}"),
            [new TemplateParam("gridKey", request.GridKey)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<GridConfigResponse>(),
            GetByGridKeyError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);
}
