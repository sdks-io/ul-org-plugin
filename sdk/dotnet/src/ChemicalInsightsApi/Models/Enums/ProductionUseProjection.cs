using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<ProductionUseProjection>))]
public sealed class ProductionUseProjection : OpenStringEnum<ProductionUseProjection>
{
    private ProductionUseProjection(string value) : base(value)
    {
    }

    public static readonly ProductionUseProjection Detail = new("detail");

    public static readonly ProductionUseProjection CipherEmissionSummary = new("cipher-emission-summary");

    public static readonly ProductionUseProjection CipherProdVol = new("cipher-prod-vol");

    public static readonly ProductionUseProjection CipherEmissionSummary2 = new("CIPHER_EMISSION_SUMMARY");

    public static readonly ProductionUseProjection CipherProdVol2 = new("CIPHER_PROD_VOL");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherEmissionSummary,
        Func<TResult> onCipherProdVol,
        Func<TResult> onCipherEmissionSummary2,
        Func<TResult> onCipherProdVol2,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherEmissionSummary => onCipherEmissionSummary(),
            _ when this == CipherProdVol => onCipherProdVol(),
            _ when this == CipherEmissionSummary2 => onCipherEmissionSummary2(),
            _ when this == CipherProdVol2 => onCipherProdVol2(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail,
        Action onCipherEmissionSummary,
        Action onCipherProdVol,
        Action onCipherEmissionSummary2,
        Action onCipherProdVol2,
        Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherEmissionSummary) onCipherEmissionSummary();
        else if (this == CipherProdVol) onCipherProdVol();
        else if (this == CipherEmissionSummary2) onCipherEmissionSummary2();
        else if (this == CipherProdVol2) onCipherProdVol2();
        else otherwise(Value);
    }
}
