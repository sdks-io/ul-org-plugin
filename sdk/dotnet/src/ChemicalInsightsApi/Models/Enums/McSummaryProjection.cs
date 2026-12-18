using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<McSummaryProjection>))]
public sealed class McSummaryProjection : OpenStringEnum<McSummaryProjection>
{
    private McSummaryProjection(string value) : base(value)
    {
    }

    public static readonly McSummaryProjection CipherMcSumMedAc50 = new("cipher-mc-sum-med-ac50");

    public TResult Match<TResult>(Func<TResult> onCipherMcSumMedAc50, Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == CipherMcSumMedAc50 => onCipherMcSumMedAc50(),
            _ => otherwise(Value)
        };

    public void Match(Action onCipherMcSumMedAc50, Action<string> otherwise)
    {
        if (this == CipherMcSumMedAc50) onCipherMcSumMedAc50();
        else otherwise(Value);
    }
}
