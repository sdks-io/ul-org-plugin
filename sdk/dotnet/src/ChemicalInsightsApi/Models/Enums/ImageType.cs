using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<ImageType>))]
public sealed class ImageType : OpenStringEnum<ImageType>
{
    private ImageType(string value) : base(value)
    {
    }

    public static readonly ImageType Png = new("png");

    public static readonly ImageType Svg = new("svg");

    public TResult Match<TResult>(Func<TResult> onPng, Func<TResult> onSvg, Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Png => onPng(),
            _ when this == Svg => onSvg(),
            _ => otherwise(Value)
        };

    public void Match(Action onPng, Action onSvg, Action<string> otherwise)
    {
        if (this == Png) onPng();
        else if (this == Svg) onSvg();
        else otherwise(Value);
    }
}
