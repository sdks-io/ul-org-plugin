using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<BioactivitySummaryProjection>))]
public sealed class BioactivitySummaryProjection : OpenStringEnum<BioactivitySummaryProjection>
{
    private BioactivitySummaryProjection(string value) : base(value)
    {
    }

    public static readonly BioactivitySummaryProjection Detail = new("detail");

    public static readonly BioactivitySummaryProjection CipherTaExecSum = new("cipher-ta-exec-sum");

    public static readonly BioactivitySummaryProjection CipherAssaySummary = new("cipher-assay-summary");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherTaExecSum,
        Func<TResult> onCipherAssaySummary,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherTaExecSum => onCipherTaExecSum(),
            _ when this == CipherAssaySummary => onCipherAssaySummary(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherTaExecSum, Action onCipherAssaySummary, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherTaExecSum) onCipherTaExecSum();
        else if (this == CipherAssaySummary) onCipherAssaySummary();
        else otherwise(Value);
    }
}
