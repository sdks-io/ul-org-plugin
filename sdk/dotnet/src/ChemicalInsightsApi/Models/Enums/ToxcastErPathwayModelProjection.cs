using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<ToxcastErPathwayModelProjection>))]
public sealed class ToxcastErPathwayModelProjection : OpenStringEnum<ToxcastErPathwayModelProjection>
{
    private ToxcastErPathwayModelProjection(string value) : base(value)
    {
    }

    public static readonly ToxcastErPathwayModelProjection Detail = new("detail");

    public static readonly ToxcastErPathwayModelProjection CipherToxcastEr = new("cipher-toxcast-er");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherToxcastEr,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherToxcastEr => onCipherToxcastEr(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherToxcastEr, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherToxcastEr) onCipherToxcastEr();
        else otherwise(Value);
    }
}
