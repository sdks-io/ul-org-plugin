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
using ChemicalInsightsApi.Requests.ChemicalCollections;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Chemical collections catalog and collection-to-chemical lookups.
/// </summary>
public sealed class ChemicalCollections
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ChemicalCollections(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Search collection by collection id using request body
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ChemicalCollectionFullResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalBatchSearchCollectionByIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns one collection by the public collection identifier stored in collection_id from the request body. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.
    /// </remarks>
    public Task<ChemicalCollectionFullResponse> ChemicalBatchSearchCollectionById(ChemicalBatchSearchCollectionByIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/collections/search/by-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<ChemicalCollectionFullResponse>(),
            ChemicalBatchSearchCollectionByIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collection by collection id using request body
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ChemicalCollectionFullResponse"/> of <see cref="ChemicalBatchSearchCollectionByIdError"/> instance.</returns>
    /// <remarks>
    /// Returns one collection by the public collection identifier stored in collection_id from the request body. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.
    /// </remarks>
    public Task<ApiResult<ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByIdError>> ChemicalBatchSearchCollectionByIdAsResult(ChemicalBatchSearchCollectionByIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/collections/search/by-id"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<ChemicalCollectionFullResponse>(),
            ChemicalBatchSearchCollectionByIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collection by name using request body
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ChemicalCollectionFullResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalBatchSearchCollectionByNameError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns one collection by name from request body. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.
    /// </remarks>
    public Task<ChemicalCollectionFullResponse> ChemicalBatchSearchCollectionByName(ChemicalBatchSearchCollectionByNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/collections/search/by-name"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<ChemicalCollectionFullResponse>(),
            ChemicalBatchSearchCollectionByNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collection by name using request body
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ChemicalCollectionFullResponse"/> of <see cref="ChemicalBatchSearchCollectionByNameError"/> instance.</returns>
    /// <remarks>
    /// Returns one collection by name from request body. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.
    /// </remarks>
    public Task<ApiResult<ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByNameError>> ChemicalBatchSearchCollectionByNameAsResult(ChemicalBatchSearchCollectionByNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/collections/search/by-name"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<ChemicalCollectionFullResponse>(),
            ChemicalBatchSearchCollectionByNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Integrate chemicals across collection groups
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="CollectionChemicalIntegrateResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalBatchSearchCollectionChemicalByCollectionGroupsError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns chemicals from the union of collection ids within each group and the intersection across groups. Supports up to three groups and five collection ids per group. Empty groups are ignored; zero effective groups and no matches return an empty array.
    /// </remarks>
    public Task<IReadOnlyList<CollectionChemicalIntegrateResponse>> ChemicalBatchSearchCollectionChemicalByCollectionGroups(ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/collection/chemicals/integrate"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<CollectionChemicalIntegrateResponse>>(),
            ChemicalBatchSearchCollectionChemicalByCollectionGroupsError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Integrate chemicals across collection groups
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="CollectionChemicalIntegrateResponse"/> of <see cref="ChemicalBatchSearchCollectionChemicalByCollectionGroupsError"/> instance.</returns>
    /// <remarks>
    /// Returns chemicals from the union of collection ids within each group and the intersection across groups. Supports up to three groups and five collection ids per group. Empty groups are ignored; zero effective groups and no matches return an empty array.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<CollectionChemicalIntegrateResponse>, ChemicalBatchSearchCollectionChemicalByCollectionGroupsError>> ChemicalBatchSearchCollectionChemicalByCollectionGroupsAsResult(ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/collection/chemicals/integrate"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<CollectionChemicalIntegrateResponse>>(),
            ChemicalBatchSearchCollectionChemicalByCollectionGroupsError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collection by collection id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ChemicalCollectionFullResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalGetCollectionByIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns one collection by the public collection identifier stored in collection_id. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.
    /// </remarks>
    public Task<ChemicalCollectionFullResponse> ChemicalGetCollectionById(ChemicalGetCollectionByIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/collections/search/by-id/{id}"),
            [new TemplateParam("id", request.Id)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalCollectionFullResponse>(),
            ChemicalGetCollectionByIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collection by collection id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ChemicalCollectionFullResponse"/> of <see cref="ChemicalGetCollectionByIdError"/> instance.</returns>
    /// <remarks>
    /// Returns one collection by the public collection identifier stored in collection_id. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.
    /// </remarks>
    public Task<ApiResult<ChemicalCollectionFullResponse, ChemicalGetCollectionByIdError>> ChemicalGetCollectionByIdAsResult(ChemicalGetCollectionByIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/collections/search/by-id/{id}"),
            [new TemplateParam("id", request.Id)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalCollectionFullResponse>(),
            ChemicalGetCollectionByIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get collection catalog
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ChemicalCollectionsResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalListCollectionError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Individual collection responses expose the table primary key as id and collection_id as collectionId. Without projection, returns a keyset page ordered by internal id, with total equal to the page size. This replaces the former default unpaginated array; use projection=full for the previous behavior. Traversal is not a snapshot. page, size and sort are not supported on the paginated branch. With an explicit projection, returns the existing unpaginated projection array; pagination parameters are ignored. Aggregate histogram projections are summaries and do not expose collection identifiers.
    /// </remarks>
    public Task<ChemicalCollectionsResponse> ChemicalListCollection(ChemicalListCollectionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/collections"),
            [],
            [
                new Param("projection", request.Projection),
                new Param("limit", request.Limit),
                new Param("nextCursor", request.NextCursor),
            ],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalCollectionsResponse>(),
            ChemicalListCollectionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get collection catalog
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ChemicalCollectionsResponse"/> of <see cref="ChemicalListCollectionError"/> instance.</returns>
    /// <remarks>
    /// Individual collection responses expose the table primary key as id and collection_id as collectionId. Without projection, returns a keyset page ordered by internal id, with total equal to the page size. This replaces the former default unpaginated array; use projection=full for the previous behavior. Traversal is not a snapshot. page, size and sort are not supported on the paginated branch. With an explicit projection, returns the existing unpaginated projection array; pagination parameters are ignored. Aggregate histogram projections are summaries and do not expose collection identifiers.
    /// </remarks>
    public Task<ApiResult<ChemicalCollectionsResponse, ChemicalListCollectionError>> ChemicalListCollectionAsResult(ChemicalListCollectionRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/collections"),
            [],
            [
                new Param("projection", request.Projection),
                new Param("limit", request.Limit),
                new Param("nextCursor", request.NextCursor),
            ],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalCollectionsResponse>(),
            ChemicalListCollectionError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List collection-chemical links
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="CollectionChemicalListResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalListCollectionChemicalError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns link records ordered by internal id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<CollectionChemicalListResponse> ChemicalListCollectionChemical(ChemicalListCollectionChemicalRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/collection/chemicals"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CollectionChemicalListResponse>(),
            ChemicalListCollectionChemicalError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// List collection-chemical links
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="CollectionChemicalListResponse"/> of <see cref="ChemicalListCollectionChemicalError"/> instance.</returns>
    /// <remarks>
    /// Returns link records ordered by internal id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.
    /// </remarks>
    public Task<ApiResult<CollectionChemicalListResponse, ChemicalListCollectionChemicalError>> ChemicalListCollectionChemicalAsResult(ChemicalListCollectionChemicalRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/collection/chemicals"),
            [],
            [new Param("limit", request.Limit), new Param("nextCursor", request.NextCursor)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<CollectionChemicalListResponse>(),
            ChemicalListCollectionChemicalError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collection by name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ChemicalCollectionFullResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalSearchCollectionByNameError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns one collection by name. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.
    /// </remarks>
    public Task<ChemicalCollectionFullResponse> ChemicalSearchCollectionByName(ChemicalSearchCollectionByNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/collections/search/by-name/{name}"),
            [new TemplateParam("name", request.Name)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalCollectionFullResponse>(),
            ChemicalSearchCollectionByNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collection by name
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ChemicalCollectionFullResponse"/> of <see cref="ChemicalSearchCollectionByNameError"/> instance.</returns>
    /// <remarks>
    /// Returns one collection by name. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.
    /// </remarks>
    public Task<ApiResult<ChemicalCollectionFullResponse, ChemicalSearchCollectionByNameError>> ChemicalSearchCollectionByNameAsResult(ChemicalSearchCollectionByNameRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/collections/search/by-name/{name}"),
            [new TemplateParam("name", request.Name)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalCollectionFullResponse>(),
            ChemicalSearchCollectionByNameError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collection chemicals by cichem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="CollectionChemicalByCichemResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalSearchCollectionChemicalByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all link rows for a cichem id. Projection controls response shape: full (link row columns), chemicaldetails (link row columns plus chemical details fields), cipher-chm-cols/cipher-exp-cols/cipher-hzd-cols/cipher-tk-cols (Chemistry/Exposure/Hazard/TK-cipher collections containing the chemical with domain-type tag names aggregated into collectionTypes), or cipher-chm-cols-histo/cipher-exp-cols-histo/cipher-hzd-cols-histo/cipher-tk-cols-histo (histogram of domain tag names across the corresponding cipher collections containing the chemical, plus an Unspecified bucket for collections with no domain tag).
    /// </remarks>
    public Task<IReadOnlyList<CollectionChemicalByCichemResponse>> ChemicalSearchCollectionChemicalByCichemId(ChemicalSearchCollectionChemicalByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/collection/chemicals/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<CollectionChemicalByCichemResponse>>(),
            ChemicalSearchCollectionChemicalByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collection chemicals by cichem id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="CollectionChemicalByCichemResponse"/> of <see cref="ChemicalSearchCollectionChemicalByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns all link rows for a cichem id. Projection controls response shape: full (link row columns), chemicaldetails (link row columns plus chemical details fields), cipher-chm-cols/cipher-exp-cols/cipher-hzd-cols/cipher-tk-cols (Chemistry/Exposure/Hazard/TK-cipher collections containing the chemical with domain-type tag names aggregated into collectionTypes), or cipher-chm-cols-histo/cipher-exp-cols-histo/cipher-hzd-cols-histo/cipher-tk-cols-histo (histogram of domain tag names across the corresponding cipher collections containing the chemical, plus an Unspecified bucket for collections with no domain tag).
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<CollectionChemicalByCichemResponse>, ChemicalSearchCollectionChemicalByCichemIdError>> ChemicalSearchCollectionChemicalByCichemIdAsResult(ChemicalSearchCollectionChemicalByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/collection/chemicals/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<CollectionChemicalByCichemResponse>>(),
            ChemicalSearchCollectionChemicalByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collection chemicals by collection id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="CollectionChemicalByCollectionResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalSearchCollectionChemicalByCollectionIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns all link rows for a collection id. Projection controls response shape: full (link row columns) or chemicaldetails (link row columns plus chemical identifier fields).
    /// </remarks>
    public Task<IReadOnlyList<CollectionChemicalByCollectionResponse>> ChemicalSearchCollectionChemicalByCollectionId(ChemicalSearchCollectionChemicalByCollectionIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/collection/chemicals/search/by-collection-id/{collectionId}"),
            [new TemplateParam("collectionId", request.CollectionId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<CollectionChemicalByCollectionResponse>>(),
            ChemicalSearchCollectionChemicalByCollectionIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search collection chemicals by collection id
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="CollectionChemicalByCollectionResponse"/> of <see cref="ChemicalSearchCollectionChemicalByCollectionIdError"/> instance.</returns>
    /// <remarks>
    /// Returns all link rows for a collection id. Projection controls response shape: full (link row columns) or chemicaldetails (link row columns plus chemical identifier fields).
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<CollectionChemicalByCollectionResponse>, ChemicalSearchCollectionChemicalByCollectionIdError>> ChemicalSearchCollectionChemicalByCollectionIdAsResult(ChemicalSearchCollectionChemicalByCollectionIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/collection/chemicals/search/by-collection-id/{collectionId}"),
            [new TemplateParam("collectionId", request.CollectionId)],
            [new Param("projection", request.Projection)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<CollectionChemicalByCollectionResponse>>(),
            ChemicalSearchCollectionChemicalByCollectionIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
