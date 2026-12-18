using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<HtppPodProjection>))]
public sealed class HtppPodProjection : OpenStringEnum<HtppPodProjection>
{
    private HtppPodProjection(string value) : base(value)
    {
    }

    public static readonly HtppPodProjection Detail = new("detail");

    public static readonly HtppPodProjection CipherPod = new("cipher-pod");

    public TResult Match<TResult>(Func<TResult> onDetail, Func<TResult> onCipherPod, Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherPod => onCipherPod(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherPod, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherPod) onCipherPod();
        else otherwise(Value);
    }
}
