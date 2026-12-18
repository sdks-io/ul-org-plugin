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
/// Exposure card snapshot and cache refresh status.
/// </summary>
public sealed class ExposureCache
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ExposureCache(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Get exposure cache statuses
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="CacheStatusResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="GetExposureCacheStatusesError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns the list of exposure cache names, statuses, and last successful refresh timestamps.
    /// </remarks>
    public Task<IReadOnlyList<CacheStatusResponse>> GetExposureCacheStatuses(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/caches"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<CacheStatusResponse>>(),
            GetExposureCacheStatusesError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get exposure cache statuses
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="CacheStatusResponse"/> of <see cref="GetExposureCacheStatusesError"/> instance.</returns>
    /// <remarks>
    /// Returns the list of exposure cache names, statuses, and last successful refresh timestamps.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<CacheStatusResponse>, GetExposureCacheStatusesError>> GetExposureCacheStatusesAsResult(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/caches"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<CacheStatusResponse>>(),
            GetExposureCacheStatusesError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get the exposure card snapshot
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ExposureCardResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="GetExposureCardSnapshotError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns the current exposure card cache snapshot with per-source cichemCount and global totalCount values. During refresh the endpoint returns an empty array.
    /// </remarks>
    public Task<IReadOnlyList<ExposureCardResponse>> GetExposureCardSnapshot(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<ExposureCardResponse>>(),
            GetExposureCardSnapshotError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get the exposure card snapshot
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ExposureCardResponse"/> of <see cref="GetExposureCardSnapshotError"/> instance.</returns>
    /// <remarks>
    /// Returns the current exposure card cache snapshot with per-source cichemCount and global totalCount values. During refresh the endpoint returns an empty array.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<ExposureCardResponse>, GetExposureCardSnapshotError>> GetExposureCardSnapshotAsResult(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<ExposureCardResponse>>(),
            GetExposureCardSnapshotError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
