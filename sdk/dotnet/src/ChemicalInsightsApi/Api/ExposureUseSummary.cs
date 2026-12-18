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
using ChemicalInsightsApi.Requests.ExposureUseSummary;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Use data summaries.
/// </summary>
public sealed class ExposureUseSummary
{
    private readonly RawClient _rawClient;
    private readonly Server _server;
    private readonly AuthSchemes _auth;

    internal ExposureUseSummary(RawClient rawClient, Server server, AuthSchemes auth)
    {
        _rawClient = rawClient;
        _server = server;
        _auth = auth;
    }

    /// <summary>
    /// Get exposure-use executive summary by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="UseSummaryResponse"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ExposureSearchUseSummaryByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns an executive summary of exposure-use data for a given Chemical Insights Registry of Chemicals Identifier.
    /// The summary includes aggregated counts across multiple data sources:
    /// - Product Use Categories
    /// - CDR Consumer Categories
    /// - CDR NAICS Codes
    /// - Products
    /// - Reported Functions
    /// - Predicted Functions (probability &gt; 0.9)
    /// - List Presence Keywords
    /// <para>
    /// Results are ordered by display_order for consistent UI presentation.
    /// </para>
    /// </remarks>
    public Task<IReadOnlyList<UseSummaryResponse>> ExposureSearchUseSummaryByCichemId(ExposureSearchUseSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/exposure/use/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<UseSummaryResponse>>(),
            ExposureSearchUseSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Get exposure-use executive summary by CIChem ID
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="IReadOnlyList{T}"/> of <see cref="UseSummaryResponse"/> of <see cref="ExposureSearchUseSummaryByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns an executive summary of exposure-use data for a given Chemical Insights Registry of Chemicals Identifier.
    /// The summary includes aggregated counts across multiple data sources:
    /// - Product Use Categories
    /// - CDR Consumer Categories
    /// - CDR NAICS Codes
    /// - Products
    /// - Reported Functions
    /// - Predicted Functions (probability &gt; 0.9)
    /// - List Presence Keywords
    /// <para>
    /// Results are ordered by display_order for consistent UI presentation.
    /// </para>
    /// </remarks>
    public Task<ApiResult<IReadOnlyList<UseSummaryResponse>, ExposureSearchUseSummaryByCichemIdError>> ExposureSearchUseSummaryByCichemIdAsResult(ExposureSearchUseSummaryByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/exposure/use/search/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            JsonResponse.Create<IReadOnlyList<UseSummaryResponse>>(),
            ExposureSearchUseSummaryByCichemIdError.Response,
            AuthScheme.Any(_auth.ApiKeyHeader, _auth.ApiKeyQuery),
            requestOptions,
            cancellationToken);
}
