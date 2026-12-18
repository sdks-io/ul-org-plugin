using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<ToxcastArPathwayModelProjection>))]
public sealed class ToxcastArPathwayModelProjection : OpenStringEnum<ToxcastArPathwayModelProjection>
{
    private ToxcastArPathwayModelProjection(string value) : base(value)
    {
    }

    public static readonly ToxcastArPathwayModelProjection Detail = new("detail");

    public static readonly ToxcastArPathwayModelProjection CipherToxcastAr = new("cipher-toxcast-ar");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherToxcastAr,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherToxcastAr => onCipherToxcastAr(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherToxcastAr, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherToxcastAr) onCipherToxcastAr();
        else otherwise(Value);
    }
}
