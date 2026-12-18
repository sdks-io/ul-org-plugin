using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<McRepresentativeSampleProjection>))]
public sealed class McRepresentativeSampleProjection : OpenStringEnum<McRepresentativeSampleProjection>
{
    private McRepresentativeSampleProjection(string value) : base(value)
    {
    }

    public static readonly McRepresentativeSampleProjection Detail = new("detail");

    public static readonly McRepresentativeSampleProjection CipherMbcDistHisto = new("cipher-mbc-dist-histo");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherMbcDistHisto,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherMbcDistHisto => onCipherMbcDistHisto(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherMbcDistHisto, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherMbcDistHisto) onCipherMbcDistHisto();
        else otherwise(Value);
    }
}
