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

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Reference lists such as QC levels and identifier types.
/// </summary>
public sealed class ChemicalReferenceData
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ChemicalReferenceData(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Get all identifier types
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IdentifierTypeResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalListIdentifierTypeError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all records from mv_identifier_types ordered by id ascending.
    /// </remarks>
    public Task<IReadOnlyList<IdentifierTypeResponse>> ChemicalListIdentifierType(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/identifier-types"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<IdentifierTypeResponse>>(),
            ChemicalListIdentifierTypeError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get all identifier types
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IdentifierTypeResponse"/> of <see cref="ChemicalListIdentifierTypeError"/> instance.</returns>
    /// <remarks>
    /// Returns all records from mv_identifier_types ordered by id ascending.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<IdentifierTypeResponse>, ChemicalListIdentifierTypeError>> ChemicalListIdentifierTypeAsResult(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/identifier-types"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<IdentifierTypeResponse>>(),
            ChemicalListIdentifierTypeError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get all QC levels
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="QcLevelResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalListQcLevelError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all records from mv_qc_levels ordered by weight ascending, then id ascending.
    /// </remarks>
    public Task<IReadOnlyList<QcLevelResponse>> ChemicalListQcLevel(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/qc-level"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<QcLevelResponse>>(),
            ChemicalListQcLevelError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get all QC levels
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="QcLevelResponse"/> of <see cref="ChemicalListQcLevelError"/> instance.</returns>
    /// <remarks>
    /// Returns all records from mv_qc_levels ordered by weight ascending, then id ascending.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<QcLevelResponse>, ChemicalListQcLevelError>> ChemicalListQcLevelAsResult(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/qc-level"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<QcLevelResponse>>(),
            ChemicalListQcLevelError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
