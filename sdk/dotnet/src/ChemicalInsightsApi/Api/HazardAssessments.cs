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
using ChemicalInsightsApi.Models.OneOf;
using ChemicalInsightsApi.Requests.HazardAssessments;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Hazard assessments, including carcinogenic classification.
/// </summary>
public sealed class HazardAssessments
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal HazardAssessments(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch search assessments by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssessmentProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardBatchSearchAssessmentByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns assessments for a batch of Chemical Insights Unique Chemical IDs.
    /// </remarks>
    public Task<AssessmentProjectionResponse> HazardBatchSearchAssessmentByCichemId(HazardBatchSearchAssessmentByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/assessments/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<AssessmentProjectionResponse>(),
            HazardBatchSearchAssessmentByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search assessments by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssessmentProjectionResponse"/> of <see cref="HazardBatchSearchAssessmentByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns assessments for a batch of Chemical Insights Unique Chemical IDs.
    /// </remarks>
    public Task<ApiResult<AssessmentProjectionResponse, HazardBatchSearchAssessmentByCichemIdError>> HazardBatchSearchAssessmentByCichemIdAsResult(HazardBatchSearchAssessmentByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/assessments/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<AssessmentProjectionResponse>(),
            HazardBatchSearchAssessmentByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search carcinogenic classification by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CarcinogenicClassificationSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardBatchSearchCarcinogenicClassificationByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns carcinogenic classification records for a batch of Chemical Insights Unique Chemical IDs.
    /// </remarks>
    public Task<CarcinogenicClassificationSearchResponse> HazardBatchSearchCarcinogenicClassificationByCichemId(HazardBatchSearchCarcinogenicClassificationByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/carcinogenic-classifications/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<CarcinogenicClassificationSearchResponse>(),
            HazardBatchSearchCarcinogenicClassificationByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search carcinogenic classification by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CarcinogenicClassificationSearchResponse"/> of <see cref="HazardBatchSearchCarcinogenicClassificationByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns carcinogenic classification records for a batch of Chemical Insights Unique Chemical IDs.
    /// </remarks>
    public Task<ApiResult<CarcinogenicClassificationSearchResponse, HazardBatchSearchCarcinogenicClassificationByCichemIdError>> HazardBatchSearchCarcinogenicClassificationByCichemIdAsResult(HazardBatchSearchCarcinogenicClassificationByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/carcinogenic-classifications/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<CarcinogenicClassificationSearchResponse>(),
            HazardBatchSearchCarcinogenicClassificationByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List assessments
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssessmentListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListAssessmentError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full assessment records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<AssessmentListResponse> HazardListAssessment(HazardListAssessmentRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/assessments"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssessmentListResponse>(),
            HazardListAssessmentError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List assessments
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssessmentListResponse"/> of <see cref="HazardListAssessmentError"/> instance.</returns>
    /// <remarks>
    /// Returns full assessment records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<AssessmentListResponse, HazardListAssessmentError>> HazardListAssessmentAsResult(HazardListAssessmentRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/assessments"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssessmentListResponse>(),
            HazardListAssessmentError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List carcinogenic classifications
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CarcinogenicClassificationListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardListCarcinogenicClassificationError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns carcinogenic classification records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<CarcinogenicClassificationListResponse> HazardListCarcinogenicClassification(HazardListCarcinogenicClassificationRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/carcinogenic-classifications"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CarcinogenicClassificationListResponse>(),
            HazardListCarcinogenicClassificationError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List carcinogenic classifications
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CarcinogenicClassificationListResponse"/> of <see cref="HazardListCarcinogenicClassificationError"/> instance.</returns>
    /// <remarks>
    /// Returns carcinogenic classification records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<CarcinogenicClassificationListResponse, HazardListCarcinogenicClassificationError>> HazardListCarcinogenicClassificationAsResult(HazardListCarcinogenicClassificationRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/carcinogenic-classifications"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CarcinogenicClassificationListResponse>(),
            HazardListCarcinogenicClassificationError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assessments by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="AssessmentProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchAssessmentByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns hazard assessment records for a single Chemical Insights Unique Chemical ID. Empty matches return data=[].
    /// </remarks>
    public Task<AssessmentProjectionResponse> HazardSearchAssessmentByCichemId(HazardSearchAssessmentByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/assessments/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssessmentProjectionResponse>(),
            HazardSearchAssessmentByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search assessments by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="AssessmentProjectionResponse"/> of <see cref="HazardSearchAssessmentByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns hazard assessment records for a single Chemical Insights Unique Chemical ID. Empty matches return data=[].
    /// </remarks>
    public Task<ApiResult<AssessmentProjectionResponse, HazardSearchAssessmentByCichemIdError>> HazardSearchAssessmentByCichemIdAsResult(HazardSearchAssessmentByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/assessments/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<AssessmentProjectionResponse>(),
            HazardSearchAssessmentByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search carcinogenic classification by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CarcinogenicClassificationSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="HazardSearchCarcinogenicClassificationByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns carcinogenic classification records for one Chemical Insights Unique Chemical ID. Empty matches return data=[].
    /// </remarks>
    public Task<CarcinogenicClassificationSearchResponse> HazardSearchCarcinogenicClassificationByCichemId(HazardSearchCarcinogenicClassificationByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/hazard/carcinogenic-classifications/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CarcinogenicClassificationSearchResponse>(),
            HazardSearchCarcinogenicClassificationByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search carcinogenic classification by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CarcinogenicClassificationSearchResponse"/> of <see cref="HazardSearchCarcinogenicClassificationByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns carcinogenic classification records for one Chemical Insights Unique Chemical ID. Empty matches return data=[].
    /// </remarks>
    public Task<ApiResult<CarcinogenicClassificationSearchResponse, HazardSearchCarcinogenicClassificationByCichemIdError>> HazardSearchCarcinogenicClassificationByCichemIdAsResult(HazardSearchCarcinogenicClassificationByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/hazard/carcinogenic-classifications/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CarcinogenicClassificationSearchResponse>(),
            HazardSearchCarcinogenicClassificationByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
