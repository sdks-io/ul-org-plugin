using System.Threading;
using System.Threading.Tasks;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Core.ErrorResponse;

internal interface IErrorResponse<TError>
{
    Task<TError> Map(ResponseContext context, CancellationToken cancellationToken);
}
