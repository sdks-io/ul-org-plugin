using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<HtppFeatureProjection>))]
public sealed class HtppFeatureProjection : OpenStringEnum<HtppFeatureProjection>
{
    private HtppFeatureProjection(string value) : base(value)
    {
    }

    public static readonly HtppFeatureProjection Detail = new("detail");

    public static readonly HtppFeatureProjection CipherHtppFeature = new("cipher-htpp-feature");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherHtppFeature,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherHtppFeature => onCipherHtppFeature(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherHtppFeature, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherHtppFeature) onCipherHtppFeature();
        else otherwise(Value);
    }
}
