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
using ChemicalInsightsApi.Models.OneOf;
using ChemicalInsightsApi.Requests.ExposureMedia;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Environmental media samples, sample summaries and study detections.
/// </summary>
public sealed class ExposureMedia
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ExposureMedia(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch search sample summaries by chemical IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="SampleSummaryProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchSampleSummaryByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns sample summaries for multiple chemical IDs. Supports projection selection via the projection query parameter.
    /// </remarks>
    public Task<IReadOnlyList<SampleSummaryProjectionResponse>> ExposureBatchSearchSampleSummaryByCichemId(ExposureBatchSearchSampleSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/media/sample-summary/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<SampleSummaryProjectionResponse>>(),
            ExposureBatchSearchSampleSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search sample summaries by chemical IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="SampleSummaryProjectionResponse"/> of <see cref="ExposureBatchSearchSampleSummaryByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns sample summaries for multiple chemical IDs. Supports projection selection via the projection query parameter.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<SampleSummaryProjectionResponse>, ExposureBatchSearchSampleSummaryByCichemIdError>> ExposureBatchSearchSampleSummaryByCichemIdAsResult(ExposureBatchSearchSampleSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/media/sample-summary/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<SampleSummaryProjectionResponse>>(),
            ExposureBatchSearchSampleSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search study detections by chemical IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="StudyDetectionProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchStudyDetectionByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns study detection records for multiple chemical IDs. Supports projection selection via the projection query parameter.
    /// </remarks>
    public Task<IReadOnlyList<StudyDetectionProjectionResponse>> ExposureBatchSearchStudyDetectionByCichemId(ExposureBatchSearchStudyDetectionByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/media/study-detections/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<StudyDetectionProjectionResponse>>(),
            ExposureBatchSearchStudyDetectionByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search study detections by chemical IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="StudyDetectionProjectionResponse"/> of <see cref="ExposureBatchSearchStudyDetectionByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns study detection records for multiple chemical IDs. Supports projection selection via the projection query parameter.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<StudyDetectionProjectionResponse>, ExposureBatchSearchStudyDetectionByCichemIdError>> ExposureBatchSearchStudyDetectionByCichemIdAsResult(ExposureBatchSearchStudyDetectionByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/media/study-detections/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<StudyDetectionProjectionResponse>>(),
            ExposureBatchSearchStudyDetectionByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get distinct harmonized media by CICHEM ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="MediaResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureGetMediaByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns distinct harmonized medium values for a specific CICHEM ID from sample summaries (with detection_count &gt; 0) and study detections.
    /// </remarks>
    public Task<IReadOnlyList<MediaResponse>> ExposureGetMediaByCichemId(ExposureGetMediaByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/media/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<MediaResponse>>(),
            ExposureGetMediaByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get distinct harmonized media by CICHEM ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="MediaResponse"/> of <see cref="ExposureGetMediaByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns distinct harmonized medium values for a specific CICHEM ID from sample summaries (with detection_count &gt; 0) and study detections.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<MediaResponse>, ExposureGetMediaByCichemIdError>> ExposureGetMediaByCichemIdAsResult(ExposureGetMediaByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/media/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<MediaResponse>>(),
            ExposureGetMediaByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sample summaries by chemical ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="SampleSummaryProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureGetSampleSummaryByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns sample summaries for the given chemical ID. Supports optional projection parameter to control response detail level.
    /// </remarks>
    public Task<IReadOnlyList<SampleSummaryProjectionResponse>> ExposureGetSampleSummaryByCichemId(ExposureGetSampleSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/media/sample-summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<SampleSummaryProjectionResponse>>(),
            ExposureGetSampleSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search sample summaries by chemical ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="SampleSummaryProjectionResponse"/> of <see cref="ExposureGetSampleSummaryByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns sample summaries for the given chemical ID. Supports optional projection parameter to control response detail level.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<SampleSummaryProjectionResponse>, ExposureGetSampleSummaryByCichemIdError>> ExposureGetSampleSummaryByCichemIdAsResult(ExposureGetSampleSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/media/sample-summary/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<SampleSummaryProjectionResponse>>(),
            ExposureGetSampleSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search study detections by chemical ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="StudyDetectionProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureGetStudyDetectionByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns study detection records for the given chemical ID. Supports optional projection parameter to control response detail level.
    /// </remarks>
    public Task<IReadOnlyList<StudyDetectionProjectionResponse>> ExposureGetStudyDetectionByCichemId(ExposureGetStudyDetectionByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/media/study-detections/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<StudyDetectionProjectionResponse>>(),
            ExposureGetStudyDetectionByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search study detections by chemical ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="StudyDetectionProjectionResponse"/> of <see cref="ExposureGetStudyDetectionByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns study detection records for the given chemical ID. Supports optional projection parameter to control response detail level.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<StudyDetectionProjectionResponse>, ExposureGetStudyDetectionByCichemIdError>> ExposureGetStudyDetectionByCichemIdAsResult(ExposureGetStudyDetectionByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/media/study-detections/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<StudyDetectionProjectionResponse>>(),
            ExposureGetStudyDetectionByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get all distinct harmonized media
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="MediaResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListMediaError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all distinct harmonized medium values from sample summaries (with detection_count &gt; 0) and study detections.
    /// </remarks>
    public Task<IReadOnlyList<MediaResponse>> ExposureListMedia(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/media"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<MediaResponse>>(),
            ExposureListMediaError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get all distinct harmonized media
    /// </summary>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="MediaResponse"/> of <see cref="ExposureListMediaError"/> instance.</returns>
    /// <remarks>
    /// Returns all distinct harmonized medium values from sample summaries (with detection_count &gt; 0) and study detections.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<MediaResponse>, ExposureListMediaError>> ExposureListMediaAsResult(RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/media"),
            [],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<MediaResponse>>(),
            ExposureListMediaError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List sample summaries
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="SampleSummaryListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListSampleSummaryError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full sample summaries records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<SampleSummaryListResponse> ExposureListSampleSummary(ExposureListSampleSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/media/sample-summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<SampleSummaryListResponse>(),
            ExposureListSampleSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List sample summaries
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="SampleSummaryListResponse"/> of <see cref="ExposureListSampleSummaryError"/> instance.</returns>
    /// <remarks>
    /// Returns full sample summaries records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<SampleSummaryListResponse, ExposureListSampleSummaryError>> ExposureListSampleSummaryAsResult(ExposureListSampleSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/media/sample-summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<SampleSummaryListResponse>(),
            ExposureListSampleSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List study detections
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="StudyDetectionListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListStudyDetectionError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full study detections records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<StudyDetectionListResponse> ExposureListStudyDetection(ExposureListStudyDetectionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/media/study-detections"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<StudyDetectionListResponse>(),
            ExposureListStudyDetectionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List study detections
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="StudyDetectionListResponse"/> of <see cref="ExposureListStudyDetectionError"/> instance.</returns>
    /// <remarks>
    /// Returns full study detections records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<StudyDetectionListResponse, ExposureListStudyDetectionError>> ExposureListStudyDetectionAsResult(ExposureListStudyDetectionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/media/study-detections"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<StudyDetectionListResponse>(),
            ExposureListStudyDetectionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
