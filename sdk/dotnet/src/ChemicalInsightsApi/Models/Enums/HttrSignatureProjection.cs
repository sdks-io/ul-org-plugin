using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<HttrSignatureProjection>))]
public sealed class HttrSignatureProjection : OpenStringEnum<HttrSignatureProjection>
{
    private HttrSignatureProjection(string value) : base(value)
    {
    }

    public static readonly HttrSignatureProjection Detail = new("detail");

    public static readonly HttrSignatureProjection CipherHttrSignature = new("cipher-httr-signature");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherHttrSignature,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherHttrSignature => onCipherHttrSignature(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail, Action onCipherHttrSignature, Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherHttrSignature) onCipherHttrSignature();
        else otherwise(Value);
    }
}
