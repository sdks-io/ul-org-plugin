using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<InVivoSummaryProjection>))]
public sealed class InVivoSummaryProjection : OpenStringEnum<InVivoSummaryProjection>
{
    private InVivoSummaryProjection(string value) : base(value)
    {
    }

    public static readonly InVivoSummaryProjection Detail = new("detail");

    public static readonly InVivoSummaryProjection CipherExecSummary = new("cipher-exec-summary");

    public static readonly InVivoSummaryProjection InVivoHuman = new("in-vivo-human");

    public static readonly InVivoSummaryProjection InVivoDoseResponse = new("in-vivo-dose-response");

    public static readonly InVivoSummaryProjection InVivoEndocrineScreening = new("in-vivo-endocrine-screening");

    public static readonly InVivoSummaryProjection InVivoMortalityResponse = new("in-vivo-mortality-response");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherExecSummary,
        Func<TResult> onInVivoHuman,
        Func<TResult> onInVivoDoseResponse,
        Func<TResult> onInVivoEndocrineScreening,
        Func<TResult> onInVivoMortalityResponse,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherExecSummary => onCipherExecSummary(),
            _ when this == InVivoHuman => onInVivoHuman(),
            _ when this == InVivoDoseResponse => onInVivoDoseResponse(),
            _ when this == InVivoEndocrineScreening => onInVivoEndocrineScreening(),
            _ when this == InVivoMortalityResponse => onInVivoMortalityResponse(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail,
        Action onCipherExecSummary,
        Action onInVivoHuman,
        Action onInVivoDoseResponse,
        Action onInVivoEndocrineScreening,
        Action onInVivoMortalityResponse,
        Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherExecSummary) onCipherExecSummary();
        else if (this == InVivoHuman) onInVivoHuman();
        else if (this == InVivoDoseResponse) onInVivoDoseResponse();
        else if (this == InVivoEndocrineScreening) onInVivoEndocrineScreening();
        else if (this == InVivoMortalityResponse) onInVivoMortalityResponse();
        else otherwise(Value);
    }
}
