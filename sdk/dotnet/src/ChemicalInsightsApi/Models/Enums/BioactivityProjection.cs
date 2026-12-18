using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<BioactivityProjection>))]
public sealed class BioactivityProjection : OpenStringEnum<BioactivityProjection>
{
    private BioactivityProjection(string value) : base(value)
    {
    }

    public static readonly BioactivityProjection Detail = new("detail");

    public static readonly BioactivityProjection CipherPotencyDetails = new("cipher-potency-details");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherPotencyDetails,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherPotencyDetails => onCipherPotencyDetails(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherPotencyDetails, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherPotencyDetails) onCipherPotencyDetails();
        else otherwise(Value);
    }
}
