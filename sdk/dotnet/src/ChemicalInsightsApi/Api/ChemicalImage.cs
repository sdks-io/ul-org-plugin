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
using ChemicalInsightsApi.Requests.ChemicalImage;

namespace ChemicalInsightsApi.Api;

/// <summary>
/// Chemical structure image rendering from SMILES.
/// </summary>
public sealed class ChemicalImage
{
    private readonly RawClient _rawClient;
    private readonly Server _server;

    internal ChemicalImage(RawClient rawClient, Server server)
    {
        _rawClient = rawClient;
        _server = server;
    }

    /// <summary>
    /// Render chemical structure image
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="BinaryContent"/> instance.</returns>
    /// <exception cref="ApiException{TError}"> of <see cref="ChemicalGetImageByCichemIdError"/> when the server returns an error response.</exception>
    /// <remarks>
    /// Returns a PNG or SVG image of the chemical structure rendered from the SMILES string for the given cichem_id.
    /// </remarks>
    public Task<BinaryContent> ChemicalGetImageByCichemId(ChemicalGetImageByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.Execute(
            _server.Default("/chemical/image/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("type", request.Type)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            BinaryResponse.Instance,
            ChemicalGetImageByCichemIdError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);

    /// <summary>
    /// Render chemical structure image
    /// </summary>
    /// <param name="request">The operation's inputs</param>
    /// <param name="requestOptions">Per-request options that change the timeout, the number of retries, the headers, the log level or the hooks for this call</param>
    /// <param name="cancellationToken">Cancellation token</param>
    /// <returns>A <see cref="Task{TResult}"/> of <see cref="ApiResult{T1, T2}"/> of <see cref="BinaryContent"/> of <see cref="ChemicalGetImageByCichemIdError"/> instance.</returns>
    /// <remarks>
    /// Returns a PNG or SVG image of the chemical structure rendered from the SMILES string for the given cichem_id.
    /// </remarks>
    public Task<ApiResult<BinaryContent, ChemicalGetImageByCichemIdError>> ChemicalGetImageByCichemIdAsResult(ChemicalGetImageByCichemIdRequest request,
        RequestOptions? requestOptions = null,
        CancellationToken cancellationToken = default) =>
        _rawClient.ExecuteResult(
            _server.Default("/chemical/image/by-cichem-id/{cichemId}"),
            [new TemplateParam("cichemId", request.CichemId)],
            [new Param("type", request.Type)],
            [],
            HttpMethod.Get,
            EmptyBody.Instance,
            BinaryResponse.Instance,
            ChemicalGetImageByCichemIdError.Response,
            AuthScheme.None,
            requestOptions,
            cancellationToken);
}
