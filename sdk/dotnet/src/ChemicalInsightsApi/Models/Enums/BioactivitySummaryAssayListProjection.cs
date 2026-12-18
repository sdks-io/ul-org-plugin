using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Enum;

namespace ChemicalInsightsApi.Models.Enums;

[JsonConverter(typeof(StringEnumConverter<BioactivitySummaryAssayListProjection>))]
public sealed class BioactivitySummaryAssayListProjection : OpenStringEnum<BioactivitySummaryAssayListProjection>
{
    private BioactivitySummaryAssayListProjection(string value) : base(value)
    {
    }

    public static readonly BioactivitySummaryAssayListProjection Detail = new("detail");

    public static readonly BioactivitySummaryAssayListProjection CipherLstCovHisto = new("cipher-lst-cov-histo");

    public static readonly BioactivitySummaryAssayListProjection CipherLstActiveHisto = new("cipher-lst-active-histo");

    public TResult Match<TResult>(Func<TResult> onDetail,
        Func<TResult> onCipherLstCovHisto,
        Func<TResult> onCipherLstActiveHisto,
        Func<string, TResult> otherwise) =>
        this switch
        {
            _ when this == Detail => onDetail(),
            _ when this == CipherLstCovHisto => onCipherLstCovHisto(),
            _ when this == CipherLstActiveHisto => onCipherLstActiveHisto(),
            _ => otherwise(Value)
        };

    public void Match(Action onDetail,
        Action onCipherLstCovHisto,
        Action onCipherLstActiveHisto,
        Action<string> otherwise)
    {
        if (this == Detail) onDetail();
        else if (this == CipherLstCovHisto) onCipherLstCovHisto();
        else if (this == CipherLstActiveHisto) onCipherLstActiveHisto();
        else otherwise(Value);
    }
}
