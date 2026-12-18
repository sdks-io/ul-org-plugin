using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<HttrPodProjection>))]
public sealed class HttrPodProjection : OpenStringEnum<HttrPodProjection>
{
    private HttrPodProjection(string value) : base(value)
    {
    }

    public static readonly HttrPodProjection Detail = new("detail");

    public static readonly HttrPodProjection CipherHttrPod = new("cipher-httr-pod");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherHttrPod,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherHttrPod => onCipherHttrPod(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherHttrPod, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherHttrPod) onCipherHttrPod();
        else otherwise(Value);
    }
}
