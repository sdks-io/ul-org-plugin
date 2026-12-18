using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<OperaCatmosEndpointProjection>))]
public sealed class OperaCatmosEndpointProjection : OpenStringEnum<OperaCatmosEndpointProjection>
{
    private OperaCatmosEndpointProjection(string value) : base(value)
    {
    }

    public static readonly OperaCatmosEndpointProjection Detail = new("detail");

    public static readonly OperaCatmosEndpointProjection CipherCatmos = new("cipher-catmos");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherCatmos,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherCatmos => onCipherCatmos(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherCatmos, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherCatmos) onCipherCatmos();
        else otherwise(Value);
    }
}
