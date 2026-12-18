using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

/// <summary>
/// Current cache status
/// </summary>
[JsonConverter(typeof(StringEnumConverter<Status>))]
public sealed class Status : OpenStringEnum<Status>
{
    private Status(string value) : base(value)
    {
    }

    public static readonly Status Ready = new("READY");

    public static readonly Status Loading = new("LOADING");

    public static readonly Status NotReady = new("NOT_READY");

    public TResult Match<TResult>(Func<TResult> onReady,
        Func<TResult> onLoading,
        Func<TResult> onNotReady,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Ready => onReady(),
            _ when this == Loading => onLoading(),
            _ when this == NotReady => onNotReady(),
            _ => otherwise(Value)
        };

    public void Match(Action onReady, Action onLoading, Action onNotReady, Action<string> otherwise)
    {
        if (this == Ready) onReady();
        else if (this == Loading) onLoading();
        else if (this == NotReady) onNotReady();
        else otherwise(Value);
    }
}
