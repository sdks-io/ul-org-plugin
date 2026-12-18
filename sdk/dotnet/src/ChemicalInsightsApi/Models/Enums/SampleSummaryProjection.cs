using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<SampleSummaryProjection>))]
public sealed class SampleSummaryProjection : OpenStringEnum<SampleSummaryProjection>
{
    private SampleSummaryProjection(string value) : base(value)
    {
    }

    public static readonly SampleSummaryProjection Detail = new("detail");

    public static readonly SampleSummaryProjection CipherSmplSmryPlot = new("cipher-smpl-smry-plot");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherSmplSmryPlot,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherSmplSmryPlot => onCipherSmplSmryPlot(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherSmplSmryPlot, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherSmplSmryPlot) onCipherSmplSmryPlot();
        else otherwise(Value);
    }
}
