using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<IviveChemicalProjection>))]
public sealed class IviveChemicalProjection : OpenStringEnum<IviveChemicalProjection>
{
    private IviveChemicalProjection(string value) : base(value)
    {
    }

    public static readonly IviveChemicalProjection Detail = new("detail");

    public static readonly IviveChemicalProjection CipherIviveChemicals = new("cipher-ivive-chemicals");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherIviveChemicals,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherIviveChemicals => onCipherIviveChemicals(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherIviveChemicals, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherIviveChemicals) onCipherIviveChemicals();
        else otherwise(Value);
    }
}
