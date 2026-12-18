using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<EmissionProjection>))]
public sealed class EmissionProjection : OpenStringEnum<EmissionProjection>
{
    private EmissionProjection(string value) : base(value)
    {
    }

    public static readonly EmissionProjection Detail = new("detail");

    public static readonly EmissionProjection CipherEmissionSummary = new("cipher-emission-summary");

    public static readonly EmissionProjection CipherEmissionSummary2 = new("CIPHER_EMISSION_SUMMARY");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherEmissionSummary,
        Func<TResult> onCipherEmissionSummary2,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherEmissionSummary => onCipherEmissionSummary(),
            _ when this == CipherEmissionSummary2 => onCipherEmissionSummary2(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail,
        Action onCipherEmissionSummary,
        Action onCipherEmissionSummary2,
        Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherEmissionSummary) onCipherEmissionSummary();
        else if (this == CipherEmissionSummary2) onCipherEmissionSummary2();
        else otherwise(Value);
    }
}
