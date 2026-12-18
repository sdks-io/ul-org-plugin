using ChemicalInsightsApi.Models.Enums;

namespace ChemicalInsightsApi.Requests.HazardAssessments;

/// <summary>
/// The inputs of the HazardSearchAssessmentByCichemId operation.
/// </summary>
public sealed record HazardSearchAssessmentByCichemIdRequest
{
    /// <summary>
    /// Chemical Insights Unique Chemical ID
    /// </summary>
    public required string CichemId { get; init; }

    /// <summary>
    /// Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, noncancer-assessments, assessments-cancer-potency. The uppercase enum names CIPHER_EXEC_SUMMARY, NONCANCER_ASSESSMENTS, and ASSESSMENTS_CANCER_POTENCY are also accepted for this query parameter, including surrounding whitespace.
    /// </summary>
    public AssessmentProjection? Projection { get; init; }
}
