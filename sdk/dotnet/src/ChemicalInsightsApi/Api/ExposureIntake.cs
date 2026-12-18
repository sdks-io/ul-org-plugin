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
using ChemicalInsightsApi.Models.AnyOf;
using ChemicalInsightsApi.Models.OneOf;
using ChemicalInsightsApi.Requests.ExposureIntake;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Intake data: exposure pathways, biomonitoring-inferred exposures, SEEM predictions and summaries.
/// </summary>
public sealed class ExposureIntake
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ExposureIntake(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Find exposure inferences by list of CiChem IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IntakeInferenceFullResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchIntakeInferenceByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns exposure inference records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<IReadOnlyList<IntakeInferenceFullResponse>> ExposureBatchSearchIntakeInferenceByCichemId(ExposureBatchSearchIntakeInferenceByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/intake/inferences/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<IntakeInferenceFullResponse>>(),
            ExposureBatchSearchIntakeInferenceByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find exposure inferences by list of CiChem IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IntakeInferenceFullResponse"/> of <see cref="ExposureBatchSearchIntakeInferenceByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns exposure inference records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<IntakeInferenceFullResponse>, ExposureBatchSearchIntakeInferenceByCichemIdError>> ExposureBatchSearchIntakeInferenceByCichemIdAsResult(ExposureBatchSearchIntakeInferenceByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/intake/inferences/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<IntakeInferenceFullResponse>>(),
            ExposureBatchSearchIntakeInferenceByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search exposure pathways by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IntakePathwayFullSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchIntakePathwayByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns exposure pathway records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<IntakePathwayFullSearchResponse> ExposureBatchSearchIntakePathwayByCichemId(ExposureBatchSearchIntakePathwayByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/intake/pathways/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IntakePathwayFullSearchResponse>(),
            ExposureBatchSearchIntakePathwayByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search exposure pathways by cichem_id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IntakePathwayFullSearchResponse"/> of <see cref="ExposureBatchSearchIntakePathwayByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns exposure pathway records for a batch of Chemical Insights Chemical Identifiers.
    /// </remarks>
    public Task<ApiResult<IntakePathwayFullSearchResponse, ExposureBatchSearchIntakePathwayByCichemIdError>> ExposureBatchSearchIntakePathwayByCichemIdAsResult(ExposureBatchSearchIntakePathwayByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/intake/pathways/search/by-cichem-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IntakePathwayFullSearchResponse>(),
            ExposureBatchSearchIntakePathwayByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find exposure predictions by list of CiChem IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IntakePredictionLookupProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureBatchSearchIntakePredictionByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns exposure prediction records for a batch of Chemical Insights Chemical Identifiers. Supports the detail (default) and seem3-consensus-path-tiles projections.
    /// </remarks>
    public Task<IReadOnlyList<IntakePredictionLookupProjectionResponse>> ExposureBatchSearchIntakePredictionByCichemId(ExposureBatchSearchIntakePredictionByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/intake/predictions/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<IntakePredictionLookupProjectionResponse>>(),
            ExposureBatchSearchIntakePredictionByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find exposure predictions by list of CiChem IDs
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IntakePredictionLookupProjectionResponse"/> of <see cref="ExposureBatchSearchIntakePredictionByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns exposure prediction records for a batch of Chemical Insights Chemical Identifiers. Supports the detail (default) and seem3-consensus-path-tiles projections.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<IntakePredictionLookupProjectionResponse>, ExposureBatchSearchIntakePredictionByCichemIdError>> ExposureBatchSearchIntakePredictionByCichemIdAsResult(ExposureBatchSearchIntakePredictionByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/intake/predictions/search/by-cichem-id"),
            [],
            [new Param("projection", request.Projection)],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<IntakePredictionLookupProjectionResponse>>(),
            ExposureBatchSearchIntakePredictionByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List exposure inferences
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IntakeInferenceListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListIntakeInferenceError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<IntakeInferenceListResponse> ExposureListIntakeInference(ExposureListIntakeInferenceRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/intake/inferences"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IntakeInferenceListResponse>(),
            ExposureListIntakeInferenceError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List exposure inferences
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IntakeInferenceListResponse"/> of <see cref="ExposureListIntakeInferenceError"/> instance.</returns>
    /// <remarks>
    /// Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<IntakeInferenceListResponse, ExposureListIntakeInferenceError>> ExposureListIntakeInferenceAsResult(ExposureListIntakeInferenceRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/intake/inferences"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IntakeInferenceListResponse>(),
            ExposureListIntakeInferenceError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List exposure pathways
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IntakePathwayListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListIntakePathwayError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<IntakePathwayListResponse> ExposureListIntakePathway(ExposureListIntakePathwayRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/intake/pathways"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IntakePathwayListResponse>(),
            ExposureListIntakePathwayError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List exposure pathways
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IntakePathwayListResponse"/> of <see cref="ExposureListIntakePathwayError"/> instance.</returns>
    /// <remarks>
    /// Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<IntakePathwayListResponse, ExposureListIntakePathwayError>> ExposureListIntakePathwayAsResult(ExposureListIntakePathwayRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/intake/pathways"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IntakePathwayListResponse>(),
            ExposureListIntakePathwayError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List exposure predictions
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ExposureIntakePredictionsResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListIntakePredictionError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Without a projection, returns full exposure prediction records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported. The seem3-consensus-histo projection returns all SEEM3-Consensus rows as a plain array, preserving duplicates and nulls without guaranteed ordering; limit and nextCursor are ignored.
    /// </remarks>
    public Task<ExposureIntakePredictionsResponse> ExposureListIntakePrediction(ExposureListIntakePredictionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/intake/predictions"),
            [],
            [
                new Param("projection", request.Projection),
                new Param("limit", request.Limit),
                new Param("nextCursor", request.NextCursor),
            ],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ExposureIntakePredictionsResponse>(),
            ExposureListIntakePredictionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List exposure predictions
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ExposureIntakePredictionsResponse"/> of <see cref="ExposureListIntakePredictionError"/> instance.</returns>
    /// <remarks>
    /// Without a projection, returns full exposure prediction records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported. The seem3-consensus-histo projection returns all SEEM3-Consensus rows as a plain array, preserving duplicates and nulls without guaranteed ordering; limit and nextCursor are ignored.
    /// </remarks>
    public Task<ApiResult<ExposureIntakePredictionsResponse, ExposureListIntakePredictionError>> ExposureListIntakePredictionAsResult(ExposureListIntakePredictionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/intake/predictions"),
            [],
            [
                new Param("projection", request.Projection),
                new Param("limit", request.Limit),
                new Param("nextCursor", request.NextCursor),
            ],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ExposureIntakePredictionsResponse>(),
            ExposureListIntakePredictionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List exposure-intake summaries
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IntakeSummaryListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureListIntakeSummaryError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns exposure-intake summary rows (SEEM3-Consensus predictions for the Total demographic joined with Total inferences) using keyset pagination ordered by cichem_id and prediction id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<IntakeSummaryListResponse> ExposureListIntakeSummary(ExposureListIntakeSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/intake/summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IntakeSummaryListResponse>(),
            ExposureListIntakeSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List exposure-intake summaries
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IntakeSummaryListResponse"/> of <see cref="ExposureListIntakeSummaryError"/> instance.</returns>
    /// <remarks>
    /// Returns exposure-intake summary rows (SEEM3-Consensus predictions for the Total demographic joined with Total inferences) using keyset pagination ordered by cichem_id and prediction id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<IntakeSummaryListResponse, ExposureListIntakeSummaryError>> ExposureListIntakeSummaryAsResult(ExposureListIntakeSummaryRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/intake/summary"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IntakeSummaryListResponse>(),
            ExposureListIntakeSummaryError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find exposure inferences by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IntakeInferenceFullResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchIntakeInferenceByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns exposure inference records for a given Chemical Insights Chemical Identifier.
    /// </remarks>
    public Task<IReadOnlyList<IntakeInferenceFullResponse>> ExposureSearchIntakeInferenceByCichemId(ExposureSearchIntakeInferenceByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/intake/inferences/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<IntakeInferenceFullResponse>>(),
            ExposureSearchIntakeInferenceByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find exposure inferences by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IntakeInferenceFullResponse"/> of <see cref="ExposureSearchIntakeInferenceByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns exposure inference records for a given Chemical Insights Chemical Identifier.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<IntakeInferenceFullResponse>, ExposureSearchIntakeInferenceByCichemIdError>> ExposureSearchIntakeInferenceByCichemIdAsResult(ExposureSearchIntakeInferenceByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/intake/inferences/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<IntakeInferenceFullResponse>>(),
            ExposureSearchIntakeInferenceByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search exposure pathways by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IntakePathwayFullSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchIntakePathwayByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns predicted exposure pathway probabilities for a given Chemical Insights Chemical Identifier.
    /// </remarks>
    public Task<IntakePathwayFullSearchResponse> ExposureSearchIntakePathwayByCichemId(ExposureSearchIntakePathwayByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/intake/pathways/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IntakePathwayFullSearchResponse>(),
            ExposureSearchIntakePathwayByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search exposure pathways by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IntakePathwayFullSearchResponse"/> of <see cref="ExposureSearchIntakePathwayByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns predicted exposure pathway probabilities for a given Chemical Insights Chemical Identifier.
    /// </remarks>
    public Task<ApiResult<IntakePathwayFullSearchResponse, ExposureSearchIntakePathwayByCichemIdError>> ExposureSearchIntakePathwayByCichemIdAsResult(ExposureSearchIntakePathwayByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/intake/pathways/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IntakePathwayFullSearchResponse>(),
            ExposureSearchIntakePathwayByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find exposure predictions by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IntakePredictionLookupProjectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchIntakePredictionByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns exposure prediction records for a given Chemical Insights Chemical Identifier. The seem3-consensus-path-tiles projection returns predicted exposure pathway probabilities from the SEEM framework, rounded to two decimal places, left-joined with SEEM3-Consensus predictions for inSeemAd. Pathways without a consensus prediction retain a null inSeemAd. Multiple consensus matches produce multiple rows; ordering is unspecified.
    /// </remarks>
    public Task<IReadOnlyList<IntakePredictionLookupProjectionResponse>> ExposureSearchIntakePredictionByCichemId(ExposureSearchIntakePredictionByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/intake/predictions/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<IntakePredictionLookupProjectionResponse>>(),
            ExposureSearchIntakePredictionByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Find exposure predictions by CiChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IntakePredictionLookupProjectionResponse"/> of <see cref="ExposureSearchIntakePredictionByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns exposure prediction records for a given Chemical Insights Chemical Identifier. The seem3-consensus-path-tiles projection returns predicted exposure pathway probabilities from the SEEM framework, rounded to two decimal places, left-joined with SEEM3-Consensus predictions for inSeemAd. Pathways without a consensus prediction retain a null inSeemAd. Multiple consensus matches produce multiple rows; ordering is unspecified.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<IntakePredictionLookupProjectionResponse>, ExposureSearchIntakePredictionByCichemIdError>> ExposureSearchIntakePredictionByCichemIdAsResult(ExposureSearchIntakePredictionByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/intake/predictions/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<IntakePredictionLookupProjectionResponse>>(),
            ExposureSearchIntakePredictionByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get exposure-intake summary by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IntakeSummaryResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchIntakeSummaryByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns exposure-intake data for a given Chemical Insights Registry of Chemicals Identifier.
    /// The data combines exposure predictions with exposure inferences for the Total demographic
    /// using the SEEM3-Consensus method.
    /// <para>
    /// The response includes:
    /// - Percentile and rank values from both inference and prediction data
    /// - 50th percentile (p50) exposure values from both sources
    /// - Chemical identifier, method, and demographic information
    /// </para>
    /// <para>
    /// Returns an empty list if no data is found for the given CIChem ID.
    /// </para>
    /// </remarks>
    public Task<IReadOnlyList<IntakeSummaryResponse>> ExposureSearchIntakeSummaryByCichemId(ExposureSearchIntakeSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/intake/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<IntakeSummaryResponse>>(),
            ExposureSearchIntakeSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get exposure-intake summary by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="IntakeSummaryResponse"/> of <see cref="ExposureSearchIntakeSummaryByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns exposure-intake data for a given Chemical Insights Registry of Chemicals Identifier.
    /// The data combines exposure predictions with exposure inferences for the Total demographic
    /// using the SEEM3-Consensus method.
    /// <para>
    /// The response includes:
    /// - Percentile and rank values from both inference and prediction data
    /// - 50th percentile (p50) exposure values from both sources
    /// - Chemical identifier, method, and demographic information
    /// </para>
    /// <para>
    /// Returns an empty list if no data is found for the given CIChem ID.
    /// </para>
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<IntakeSummaryResponse>, ExposureSearchIntakeSummaryByCichemIdError>> ExposureSearchIntakeSummaryByCichemIdAsResult(ExposureSearchIntakeSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/intake/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<IntakeSummaryResponse>>(),
            ExposureSearchIntakeSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
