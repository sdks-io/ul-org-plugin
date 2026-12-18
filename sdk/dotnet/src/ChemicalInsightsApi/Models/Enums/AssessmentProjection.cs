using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<AssessmentProjection>))]
public sealed class AssessmentProjection : OpenStringEnum<AssessmentProjection>
{
    private AssessmentProjection(string value) : base(value)
    {
    }

    public static readonly AssessmentProjection Detail = new("detail");

    public static readonly AssessmentProjection CipherExecSummary = new("cipher-exec-summary");

    public static readonly AssessmentProjection NoncancerAssessments = new("noncancer-assessments");

    public static readonly AssessmentProjection AssessmentsCancerPotency = new("assessments-cancer-potency");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherExecSummary,
        Func<TResult> onNoncancerAssessments,
        Func<TResult> onAssessmentsCancerPotency,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherExecSummary => onCipherExecSummary(),
            _ when this == NoncancerAssessments => onNoncancerAssessments(),
            _ when this == AssessmentsCancerPotency => onAssessmentsCancerPotency(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail,
        Action onCipherExecSummary,
        Action onNoncancerAssessments,
        Action onAssessmentsCancerPotency,
        Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherExecSummary) onCipherExecSummary();
        else if (this == NoncancerAssessments) onNoncancerAssessments();
        else if (this == AssessmentsCancerPotency) onAssessmentsCancerPotency();
        else otherwise(Value);
    }
}
