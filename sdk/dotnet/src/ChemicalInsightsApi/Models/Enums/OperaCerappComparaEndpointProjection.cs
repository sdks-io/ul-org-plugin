using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<OperaCerappComparaEndpointProjection>))]
public sealed class OperaCerappComparaEndpointProjection : OpenStringEnum<OperaCerappComparaEndpointProjection>
{
    private OperaCerappComparaEndpointProjection(string value) : base(value)
    {
    }

    public static readonly OperaCerappComparaEndpointProjection Detail = new("detail");

    public static readonly OperaCerappComparaEndpointProjection CipherCompara = new("cipher-compara");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherCompara,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherCompara => onCipherCompara(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherCompara, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherCompara) onCipherCompara();
        else otherwise(Value);
    }
}
