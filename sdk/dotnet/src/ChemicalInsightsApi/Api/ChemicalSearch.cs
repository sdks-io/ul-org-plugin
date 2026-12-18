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
using ChemicalInsightsApi.Requests.ChemicalSearch;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Chemical search by name, identifier or modified search value.
/// </summary>
public sealed class ChemicalSearch
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ChemicalSearch(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Batch search chemicals by modified value equality
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ChemicalBatchSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalBatchSearchChemicalByEqualError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Accepts UTF-8 newline-separated terms (LF, CRLF or CR). Trims each line and ignores blank lines.
    /// Uses the same normalization and equality lookup as GET equal, with no prefix/contains fallback.
    /// The number of nonblank terms is limited to the shared batch maximum (see API limits), with 255 characters per
    /// trimmed term (configurable) and 1,048,576 request-body bytes (configurable). Validates the whole batch before lookup.
    /// Returns all exact matches, grouped by input order and ordered by rank, search value and id
    /// within each term. Repeated inputs and duplicate chemicals are retained. isDuplicate is true
    /// if a nonblank cichemId was already returned in this request, otherwise false.
    /// Each unmatched term returns one row with null chemical fields, the submitted searchValue,
    /// existing no-match messages in searchMsg and CASRN/InChIKey suggestions when available.
    /// Matched rows have empty searchMsg and suggestions. No projection, sorting or result truncation.
    /// </remarks>
    public Task<IReadOnlyList<ChemicalBatchSearchResponse>> ChemicalBatchSearchChemicalByEqual(ChemicalBatchSearchChemicalByEqualRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/search/equal"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<ChemicalBatchSearchResponse>>(),
            ChemicalBatchSearchChemicalByEqualError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Batch search chemicals by modified value equality
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="ChemicalBatchSearchResponse"/> of <see cref="ChemicalBatchSearchChemicalByEqualError"/> instance.</returns>
    /// <remarks>
    /// Accepts UTF-8 newline-separated terms (LF, CRLF or CR). Trims each line and ignores blank lines.
    /// Uses the same normalization and equality lookup as GET equal, with no prefix/contains fallback.
    /// The number of nonblank terms is limited to the shared batch maximum (see API limits), with 255 characters per
    /// trimmed term (configurable) and 1,048,576 request-body bytes (configurable). Validates the whole batch before lookup.
    /// Returns all exact matches, grouped by input order and ordered by rank, search value and id
    /// within each term. Repeated inputs and duplicate chemicals are retained. isDuplicate is true
    /// if a nonblank cichemId was already returned in this request, otherwise false.
    /// Each unmatched term returns one row with null chemical fields, the submitted searchValue,
    /// existing no-match messages in searchMsg and CASRN/InChIKey suggestions when available.
    /// Matched rows have empty searchMsg and suggestions. No projection, sorting or result truncation.
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<ChemicalBatchSearchResponse>, ChemicalBatchSearchChemicalByEqualError>> ChemicalBatchSearchChemicalByEqualAsResult(ChemicalBatchSearchChemicalByEqualRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/search/equal"),
            [],
            [],
            [new HeaderParam("Idempotency-Key", Guid.NewGuid())],
            HttpMethod.Post,
            JsonRequest.Create(request.Body),
            JsonResponse.Create<IReadOnlyList<ChemicalBatchSearchResponse>>(),
            ChemicalBatchSearchChemicalByEqualError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search chemicals by modified value contains
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ChemicalSearchStandardSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalSearchChemicalByContainError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and returns rows whose modified value contains the normalized word.
    /// </remarks>
    public Task<ChemicalSearchStandardSearchResponse> ChemicalSearchChemicalByContain(ChemicalSearchChemicalByContainRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/search/contain/{word}"),
            [new TemplateParam("word", request.Word)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalSearchStandardSearchResponse>(),
            ChemicalSearchChemicalByContainError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search chemicals by modified value contains
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ChemicalSearchStandardSearchResponse"/> of <see cref="ChemicalSearchChemicalByContainError"/> instance.</returns>
    /// <remarks>
    /// Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and returns rows whose modified value contains the normalized word.
    /// </remarks>
    public Task<ApiResult<ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByContainError>> ChemicalSearchChemicalByContainAsResult(ChemicalSearchChemicalByContainRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/search/contain/{word}"),
            [new TemplateParam("word", request.Word)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalSearchStandardSearchResponse>(),
            ChemicalSearchChemicalByContainError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search chemicals by modified value equality
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ChemicalSearchStandardSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalSearchChemicalByEqualError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and returns rows whose modified value exactly matches the normalized word.
    /// </remarks>
    public Task<ChemicalSearchStandardSearchResponse> ChemicalSearchChemicalByEqual(ChemicalSearchChemicalByEqualRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/search/equal/{word}"),
            [new TemplateParam("word", request.Word)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalSearchStandardSearchResponse>(),
            ChemicalSearchChemicalByEqualError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search chemicals by modified value equality
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ChemicalSearchStandardSearchResponse"/> of <see cref="ChemicalSearchChemicalByEqualError"/> instance.</returns>
    /// <remarks>
    /// Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and returns rows whose modified value exactly matches the normalized word.
    /// </remarks>
    public Task<ApiResult<ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByEqualError>> ChemicalSearchChemicalByEqualAsResult(ChemicalSearchChemicalByEqualRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/search/equal/{word}"),
            [new TemplateParam("word", request.Word)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalSearchStandardSearchResponse>(),
            ChemicalSearchChemicalByEqualError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search chemicals by identifier, name or value prefix
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ChemicalSearchStandardSearchResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalSearchChemicalByStartWithError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Multi-step chemical search.
    /// <list type="number">
    ///   <item><description>Pre-processing: trim + uppercase; EC numbers (NNN-NNN-N), CASRN (leading zeros stripped), InChIKeys and numeric values (e.g. partial CASRN <c>1912-24</c>) keep their dashes; unicode dashes are normalized; otherwise <c>-</c> is replaced by a space.</description></item>
    ///   <item><description>Exact step: rows whose modified value equals the word (or the word without spaces) for the configured identifier/name types.</description></item>
    ///   <item><description>Prefix step (skipped for CASRN, CI chemical/compound ids, DTXSID/DTXCID, or when the first exact hit is a CASRN): rows whose modified value starts with the word, limited to <c>top</c>. InChIKey values are included only when the word is at least 14 characters long.</description></item>
    ///   <item><description>Post-processing: exact rows first, de-duplicated by chemical (first row wins), limited to <c>top</c>.</description></item>
    /// </list>
    /// <para>
    /// No match returns <c>200</c> with empty <c>data</c>, explanatory <c>messages</c> and optional <c>suggestions</c> (e.g. a formatted CASRN for digits-only input, or related InChIKeys).
    /// </para>
    /// </remarks>
    public Task<ChemicalSearchStandardSearchResponse> ChemicalSearchChemicalByStartWith(ChemicalSearchChemicalByStartWithRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/search/start-with/{word}"),
            [new TemplateParam("word", request.Word)],
            [new Param("top", request.Top)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalSearchStandardSearchResponse>(),
            ChemicalSearchChemicalByStartWithError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Search chemicals by identifier, name or value prefix
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="ChemicalSearchStandardSearchResponse"/> of <see cref="ChemicalSearchChemicalByStartWithError"/> instance.</returns>
    /// <remarks>
    /// Multi-step chemical search.
    /// <list type="number">
    ///   <item><description>Pre-processing: trim + uppercase; EC numbers (NNN-NNN-N), CASRN (leading zeros stripped), InChIKeys and numeric values (e.g. partial CASRN <c>1912-24</c>) keep their dashes; unicode dashes are normalized; otherwise <c>-</c> is replaced by a space.</description></item>
    ///   <item><description>Exact step: rows whose modified value equals the word (or the word without spaces) for the configured identifier/name types.</description></item>
    ///   <item><description>Prefix step (skipped for CASRN, CI chemical/compound ids, DTXSID/DTXCID, or when the first exact hit is a CASRN): rows whose modified value starts with the word, limited to <c>top</c>. InChIKey values are included only when the word is at least 14 characters long.</description></item>
    ///   <item><description>Post-processing: exact rows first, de-duplicated by chemical (first row wins), limited to <c>top</c>.</description></item>
    /// </list>
    /// <para>
    /// No match returns <c>200</c> with empty <c>data</c>, explanatory <c>messages</c> and optional <c>suggestions</c> (e.g. a formatted CASRN for digits-only input, or related InChIKeys).
    /// </para>
    /// </remarks>
    public Task<ApiResult<ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByStartWithError>> ChemicalSearchChemicalByStartWithAsResult(ChemicalSearchChemicalByStartWithRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/search/start-with/{word}"),
            [new TemplateParam("word", request.Word)],
            [new Param("top", request.Top)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<ChemicalSearchStandardSearchResponse>(),
            ChemicalSearchChemicalByStartWithError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
