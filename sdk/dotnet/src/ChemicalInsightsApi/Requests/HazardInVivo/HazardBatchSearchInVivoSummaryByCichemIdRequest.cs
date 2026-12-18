using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardInVivo;

/// <summary>
/// The inputs of the HazardBatchSearchInVivoSummaryByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchInVivoSummaryByCichemIdRequest
{
    /// <summary>
    /// Response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public InVivoSummaryProjection? Projection { get; init; }

    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required InVivoSummaryBatchByCichemIdRequest Body { get; init; }
}
