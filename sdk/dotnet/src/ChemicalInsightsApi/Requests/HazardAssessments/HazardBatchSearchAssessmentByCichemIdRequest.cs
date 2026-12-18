using ChemicalInsightsApi.Models;
using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardAssessments;

/// <summary>
/// The inputs of the HazardBatchSearchAssessmentByCichemId operation.
/// </summary>
public sealed record HazardBatchSearchAssessmentByCichemIdRequest
{
    /// <summary>
    /// Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, noncancer-assessments, assessments-cancer-potency. The uppercase enum names are also accepted, including surrounding whitespace.
    /// </summary>
    public AssessmentProjection? Projection { get; init; }

    /// <summary>
    /// Batch lookup request by cichem_id values
    /// </summary>
    public required AssessmentBatchByCichemIdRequest Body { get; init; }
}
